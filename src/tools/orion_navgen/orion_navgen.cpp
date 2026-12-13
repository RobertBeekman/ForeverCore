// Orion: builds Orion's own navigation mesh for a player body from the extracted maps/vmaps.
//
// Geometry comes from TerrainBuilder (terrain, buildings, small models, liquids); everything after that is Orion's own:
//  - each 533-yard map tile becomes 32 x 32 Detour tiles of 16.7 yards, built in parallel;
//  - Detour tiles touching a building use 0.107-yard cells, the rest 0.214 (thin models still block there); cell height 0.1;
//  - player body rules: 50 degree slopes, 0.94 step, 0.3055 radius, 1.11 minimum height (the smallest playable body);
//  - per cell: headroom band from terrain and buildings only (small models don't stop you by height), measured to the lowest
//    surface above anywhere within the body's radius (a sloping plank beside you hits your head), indoor, and "on an object"
//    (the top of a chair, table or crate you'd climb onto: only a hurried route uses those).
//
// Output is for Detour's tile cache, so Orion can drop live objects (chairs, closed doors) onto the mesh at run time: compressed
// height layers instead of finished tiles. Tiles are small because a layer stores one byte per cell for size and height.
//  <out>/MMMM.onav: dtNavMeshParams plus the tile cache settings for fine and coarse tiles.
//  <out>/MMMM_XX_YY.otile: every compressed layer of that map tile, each with the cache (fine or coarse) it belongs to.
// Usage: orion_navgen <map> <tileX,tileY>[;<tileX,tileY>...] [--threads N] [--input dir] [--out dir]
// Polygon flags (Orion sets them when it builds the tiles): terrain bit (ground 0x1, water 0x4, magma 0x8) | headroom band << 8
// (under 1.62, under 2.04, under 2.75, more) | headroom under 1.62 / 2.04 / 2.75 as bits 5-7 (for excluding by body height) |
// indoor << 10 | on an object << 11.

#include "DB2FileLoader.h"
#include "DB2FileSystemSource.h"
#include "ExtractorDB2LoadInfo.h"
#include "MMapDefines.h"
#include "TerrainBuilder.h"
#include "VMapManager.h"
#include <DetourNavMesh.h>
#include <DetourNavMeshBuilder.h>
#include <DetourTileCache.h>
#include <DetourTileCacheBuilder.h>
#include <Recast.h>
#include <zlib.h>
#include "Memory.h"
#include "StringFormat.h"
#include <atomic>
#include <filesystem>
#include <chrono>
#include <condition_variable>
#include <cmath>
#include <limits>
#include <queue>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <future>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <unordered_map>
#include <vector>

namespace
{
    constexpr float GridSize = MMAP::GRID_SIZE;
    constexpr int TilesPerGrid = 32;                      // Detour tiles per map tile, per side
    constexpr float TileSize = GridSize / TilesPerGrid;   // 16.67 yards
    constexpr int PerGrid = TilesPerGrid * TilesPerGrid;
    constexpr int FineCells = 156;                        // cells per Detour tile side near buildings: 0.1068
    constexpr int CoarseCells = 78;                       // in open terrain: 0.2137
    constexpr float CellHeight = 0.1f;                    // a layer holds 255 steps: 25.5 yards of height per tile
    constexpr float TallCellHeight = 0.2f;                // for the rare tile steeper than that: 51 yards
    constexpr float ObjectStep = 0.3f;                    // an object surface you step up onto by more than this is furniture

    constexpr float MaxSlopeDegrees = 50.f;
    constexpr float StepHeight = 0.94f;
    constexpr float BodyRadius = 0.3055f;
    constexpr float MinBodyHeight = 1.11f;                // the smallest playable body (gnome 1.056 and 1.100) fits
    // Headroom band edges: a body may use a band only where the band's lowest headroom is at least its height. Placed at the
    // playable bodies (collision heights from the client's models): up to 1.62 gnomes, goblins and dwarves (1.53, 1.61); up to
    // 2.04 the 2.03 races; up to 2.75 a female troll (2.43) and a dwarf on a ram (2.67); above that taller mounts.
    constexpr float HeadroomEdges[3] = { 1.62f, 2.04f, 2.75f };
    constexpr float SwimDepth = 1.3f;                     // water this deep is swum, shallower waded (a dwarf floats with feet 1.3
                                                          // below the surface; other races still to measure)
    constexpr float BankRise = 5.f;                       // how far terrain can rise above water within one 4-yard water square
    constexpr float LinkReach = 8.0f;                     // jump and drop links reach this far from the edge (a running jump
                                                          // down 2 yards lands about 7 yards out)
    constexpr float Margin = LinkReach + 1.5f;            // geometry gathered beyond a tile's edge
    constexpr float JumpPeak = 1.64f;                     // measured: a standing jump rises 1.64 yards
    constexpr float JumpAirtime = 0.825f;                 // and lands after 0.825 s on flat ground
    constexpr float RunSpeed = 7.0f;                      // run speed, yards per second
    constexpr float SafeFall = 14.5f;                     // falls shorter than this do no damage (server fall code)
    constexpr float WaterFall = 40.f;                     // falls into deep water do no damage: drops into it are kept up to this
    constexpr float WaterReach = 14.f;                    // and may carry this far forward (a 27-yard fall at run speed: 12 yards)
    constexpr float LinkBodyHeight = 1.8f;                // the body an arc must clear: dwarves to night elves on foot

    constexpr uint32 Magic = 0x564E414F;                  // "ONAV"
    constexpr uint32 Version = 4;

    // Area codes in the layers: 1 + kind + 4 * band + 16 * indoor + 32 * on an object (1..63). The tile cache never puts two
    // codes in one region, so every polygon has one band and one of each tag; Orion decodes them into flags.
    // KindDive: the bed of deep water under rock (an underwater passage), swum along under water.
    enum Kind : uint8 { KindGround = 0, KindWater = 1, KindMagma = 2, KindDive = 3 };
    uint8 Code(int kind, int band, bool indoor, bool onObject = false)
    {
        return uint8(1 + kind + 4 * band + (indoor ? 16 : 0) + (onObject ? 32 : 0));
    }

    // Tile cache settings for one cell size. Fine and coarse tiles live in two caches over one navmesh.
    // Caches: 0 fine, 1 coarse, 2 fine and tall, 3 coarse and tall (tall: 0.2 height steps, for tiles too steep for 0.1).
    dtTileCacheParams CacheParams(int cache)
    {
        dtTileCacheParams p{};
        p.orig[0] = -32 * GridSize;
        p.orig[1] = 0.f;
        p.orig[2] = -32 * GridSize;
        bool const fine = (cache & 1) == 0;
        p.width = fine ? FineCells : CoarseCells;
        p.height = p.width;
        p.cs = TileSize / p.width;
        p.ch = cache >= 2 ? TallCellHeight : CellHeight;
        p.walkableHeight = MinBodyHeight;
        p.walkableRadius = BodyRadius;
        p.walkableClimb = StepHeight;
        p.maxSimplificationError = 1.3f;
        p.maxTiles = 1 << 18;
        p.maxObstacles = 4096;
        return p;
    }

    struct ZlibCompressor : dtTileCacheCompressor
    {
        int maxCompressedSize(int bufferSize) override { return int(compressBound(uLong(bufferSize))); }
        dtStatus compress(unsigned char const* buffer, int bufferSize, unsigned char* compressed, int maxCompressedSize,
            int* compressedSize) override
        {
            uLongf size = uLongf(maxCompressedSize);
            if (compress2(compressed, &size, buffer, uLong(bufferSize), 6) != Z_OK)
                return DT_FAILURE;
            *compressedSize = int(size);
            return DT_SUCCESS;
        }
        dtStatus decompress(unsigned char const* compressed, int compressedSize, unsigned char* buffer, int maxBufferSize,
            int* bufferSize) override
        {
            uLongf size = uLongf(maxBufferSize);
            if (uncompress(buffer, &size, compressed, uLong(compressedSize)) != Z_OK)
                return DT_FAILURE;
            *bufferSize = int(size);
            return DT_SUCCESS;
        }
    };

    // Recast stage timers, summed over all tiles when ORION_NAV_TIMES is set.
    std::atomic<long long> StageMicros[RC_MAX_TIMERS];

    class TimedContext : public rcContext
    {
    public:
        explicit TimedContext(bool on) : rcContext(on) {}

    protected:
        void doResetTimers() override {}
        void doStartTimer(rcTimerLabel label) override { start[label] = std::chrono::steady_clock::now(); }
        void doStopTimer(rcTimerLabel label) override
        {
            StageMicros[label] += std::chrono::duration_cast<std::chrono::microseconds>(std::chrono::steady_clock::now() - start[label]).count();
        }

    private:
        std::chrono::steady_clock::time_point start[RC_MAX_TIMERS];
    };

    std::unordered_map<uint32, uint8> LiquidTypes;
    std::unordered_map<uint32, int16> ParentMaps;

    std::unique_ptr<VMAP::VMapManager> CreateVMapManager(uint32 mapId)
    {
        auto vmgr = std::make_unique<VMAP::VMapManager>();
        while (true)
        {
            auto p = ParentMaps.find(mapId);
            int32 parent = p != ParentMaps.end() ? p->second : -1;
            vmgr->InitializeThreadUnsafe(mapId, parent);
            if (parent < 0)
                break;
            mapId = uint32(parent);
        }

        vmgr->GetLiquidFlagsPtr = [](uint32 liquidId) -> uint32
        {
            auto it = LiquidTypes.find(liquidId);
            return it != LiquidTypes.end() ? (1u << it->second) : 0u;
        };
        vmgr->LoadPathOnlyModels = true;
        return vmgr;
    }

    void LoadDb2(std::string const& dbc)
    {
        {
            DB2FileSystemSource source(dbc + "/LiquidType.db2");
            DB2FileLoader db2;
            db2.Load(&source, &LiquidTypeLoadInfo::Instance);
            for (uint32 i = 0; i < db2.GetRecordCount(); ++i)
                if (DB2Record r = db2.GetRecord(i))
                    LiquidTypes[r.GetId()] = r.GetUInt8("SoundBank");
        }
        {
            DB2FileSystemSource source(dbc + "/Map.db2");
            DB2FileLoader db2;
            db2.Load(&source, &MapLoadInfo::Instance);
            for (uint32 i = 0; i < db2.GetRecordCount(); ++i)
                if (DB2Record r = db2.GetRecord(i))
                {
                    int16 parent = int16(r.GetUInt16("ParentMapID"));
                    if (parent < 0)
                        parent = int16(r.GetUInt16("CosmeticParentMapID"));
                    ParentMaps[r.GetId()] = parent;
                }
        }
    }

    // One map tile's geometry, with triangles bucketed per Detour tile.
    struct Geometry
    {
        MMAP::MeshData mesh;
        float minY = 0, maxY = 0;
        float originX = 0, originZ = 0;                      // Recast bmin of the map tile
        std::vector<int> solidBuckets[TilesPerGrid * TilesPerGrid];
        std::vector<int> liquidBuckets[TilesPerGrid * TilesPerGrid];
        bool detailed[TilesPerGrid * TilesPerGrid] = {};     // a building touches the tile: fine cells
        bool hasModels[TilesPerGrid * TilesPerGrid] = {};    // a small model touches the tile
    };

    void Bucket(std::vector<float> const& verts, std::vector<int> const& tris, float originX, float originZ,
        std::vector<int>* buckets, std::vector<uint8> const* tags, bool* detailed, bool* hasModels)
    {
        for (std::size_t t = 0; t < tris.size() / 3; ++t)
        {
            float minX = 1e9f, maxX = -1e9f, minZ = 1e9f, maxZ = -1e9f;
            for (int k = 0; k < 3; ++k)
            {
                float const* v = &verts[tris[t * 3 + k] * 3];
                minX = std::min(minX, v[0]); maxX = std::max(maxX, v[0]);
                minZ = std::min(minZ, v[2]); maxZ = std::max(maxZ, v[2]);
            }

            int x0 = std::max(0, int(std::floor((minX - Margin - originX) / TileSize)));
            int x1 = std::min(TilesPerGrid - 1, int(std::floor((maxX + Margin - originX) / TileSize)));
            int z0 = std::max(0, int(std::floor((minZ - Margin - originZ) / TileSize)));
            int z1 = std::min(TilesPerGrid - 1, int(std::floor((maxZ + Margin - originZ) / TileSize)));
            uint8 tag = tags && t < tags->size() ? (*tags)[t] : 0;
            for (int z = z0; z <= z1; ++z)
                for (int x = x0; x <= x1; ++x)
                {
                    int i = x + z * TilesPerGrid;
                    buckets[i].push_back(int(t));
                    if (detailed && (tag & 3) == 1)
                        detailed[i] = true;
                    if (hasModels && (tag & 3) == 2)
                        hasModels[i] = true;
                }
        }
    }

    // Where the exact water files (.liq, from mapextractor -W 1) are: <input>/orion-water/maps. Set in main.
    std::string WaterDir;

    // Where the fine road masks (.rfine, from mapextractor -R 1 with Polestar's road textures) are: <input>/orion-road/maps, and the
    // map being built. Empty when there are none: no road is tagged.
    std::string RoadDir;
    uint32 RoadMapId = 0;

    struct RoadTile { float x0 = 0, y0 = 0, step = 1; uint32 n = 0; std::vector<uint8> grid; };
    std::mutex RoadMutex;
    std::unordered_map<uint32, std::shared_ptr<RoadTile const>> RoadTiles;

    // How much road the client paints at a point (WoW x, y): 0..255, road from 128. Map tiles' masks are loaded once, shared by the
    // build threads.
    int RoadAt(float x, float y)
    {
        int const ty = int(std::floor(32.f - x / 533.33333f)), tx = int(std::floor(32.f - y / 533.33333f));
        if (RoadDir.empty() || ty < 0 || tx < 0 || ty > 63 || tx > 63)
            return 0;
        std::shared_ptr<RoadTile const> tile;
        {
            std::lock_guard l(RoadMutex);
            auto found = RoadTiles.find(uint32(ty * 64 + tx));
            if (found == RoadTiles.end())
            {
                std::shared_ptr<RoadTile> t;
                std::string const path = Trinity::StringFormat("{}/{:04}_{:02}_{:02}.rfine", RoadDir, RoadMapId, ty, tx);
                if (FILE* f = std::fopen(path.c_str(), "rb"))
                {
                    uint32 header[4];
                    float place[3];
                    uint32 n = 0;
                    if (std::fread(header, sizeof(header), 1, f) == 1 && header[0] == 0x314E4652u && std::fread(place, sizeof(place), 1, f) == 1
                        && std::fread(&n, sizeof(n), 1, f) == 1 && n > 0 && n <= 4096)
                    {
                        t = std::make_shared<RoadTile>();
                        t->x0 = place[0], t->y0 = place[1], t->step = place[2], t->n = n;
                        t->grid.resize(std::size_t(n) * n);
                        if (std::fread(t->grid.data(), 1, t->grid.size(), f) != t->grid.size())
                            t.reset();
                    }
                    std::fclose(f);
                }
                found = RoadTiles.emplace(uint32(ty * 64 + tx), t).first;
            }
            tile = found->second;
        }
        if (!tile)
            return 0;
        int const r = int((tile->x0 - x) / tile->step), c = int((tile->y0 - y) / tile->step);
        if (r < 0 || c < 0 || r >= int(tile->n) || c >= int(tile->n))
            return 0;
        return tile->grid[std::size_t(r) * tile->n + std::size_t(c)];
    }

    // Adds the exact water of a map tile and its 8 neighbours to the mesh: each water square from the client's map files with its
    // own four corner heights, every layer (a chunk can hold separate pools at different heights). Deep ocean is left out, as the
    // server's generator does. Returns false when the water files are missing.
    bool LoadExactWater(uint32 mapId, uint32 tileX, uint32 tileY, MMAP::MeshData& mesh)
    {
        constexpr float Part = GridSize / 128.f;
        bool any = false;
        for (int nx = int(tileX) - 1; nx <= int(tileX) + 1; ++nx)
            for (int ny = int(tileY) - 1; ny <= int(tileY) + 1; ++ny)
            {
                std::string const path = Trinity::StringFormat("{}/{:04}_{:02}_{:02}.liq", WaterDir, mapId, nx, ny);
                auto file = Trinity::make_unique_ptr_with_deleter<&::fclose>(fopen(path.c_str(), "rb"));
                if (!file)
                    continue;
                uint32 header[3];
                if (fread(header, sizeof(header), 1, file.get()) != 1 || header[0] != 0x51494C4F || header[1] != 1)
                    continue;
                any = true;
                float const xoffset = (float(nx) - 32) * GridSize, yoffset = (float(ny) - 32) * GridSize;
                for (uint32 n = 0; n < header[2]; ++n)
                {
                    uint8 head[4];
                    float h[4];
                    if (fread(head, 4, 1, file.get()) != 1 || fread(h, sizeof(h), 1, file.get()) != 1)
                        break;
                    uint8 const kind = head[2] & 0x7F;
                    if (head[2] & 0x80)
                        continue;  // deep ocean
                    int const col = head[0], row = head[1];
                    int const base = int(mesh.liquidVerts.size() / 3);
                    int const corner[4][2] = { { row, col }, { row, col + 1 }, { row + 1, col }, { row + 1, col + 1 } };
                    for (int k = 0; k < 4; ++k)
                    {
                        mesh.liquidVerts.push_back(-(yoffset + corner[k][1] * Part));
                        mesh.liquidVerts.push_back(h[k]);
                        mesh.liquidVerts.push_back(-(xoffset + corner[k][0] * Part));
                    }

                    int const tris[6] = { base, base + 2, base + 1, base + 1, base + 2, base + 3 };
                    mesh.liquidTris.insert(mesh.liquidTris.end(), tris, tris + 6);
                    uint8 const type = kind >= 3 ? NAV_AREA_MAGMA_SLIME : NAV_AREA_WATER;
                    mesh.liquidType.push_back(type);
                    mesh.liquidType.push_back(type);
                }
            }

        return any;
    }

    std::unique_ptr<Geometry> LoadGeometry(MMAP::TerrainBuilder& terrain, uint32 mapId, uint32 tileX, uint32 tileY)
    {
        auto g = std::make_unique<Geometry>();
        std::unique_ptr<VMAP::VMapManager> vmgr = CreateVMapManager(mapId);
        terrain.loadMap(mapId, tileX, tileY, g->mesh, vmgr.get());
        terrain.loadVMap(mapId, tileX, tileY, g->mesh, vmgr.get());
        LoadExactWater(mapId, tileX, tileY, g->mesh);
        if (g->mesh.solidVerts.empty() && g->mesh.liquidVerts.empty())
            return nullptr;

        g->mesh.solidTriOrion.resize(g->mesh.solidTris.size() / 3, 0);
        // ORION_NAV_DUMP: the input geometry near the point, for the 3D viewer: T <tag> and W lines with three corners each in WoW
        // coordinates (tag 0 terrain, 1 building, 5 indoor building, 2 small model).
        if (char const* dump = std::getenv("ORION_NAV_DUMP"))
        {
            float px, py, pr;
            char base[512];
            if (std::sscanf(dump, "%f %f %f %511s", &px, &py, &pr, base) == 4)
            {
                std::string text;
                auto add = [&](char const* kind, int tag, std::vector<float> const& verts, int const* tri)
                {
                    float const* v[3] = { &verts[tri[0] * 3], &verts[tri[1] * 3], &verts[tri[2] * 3] };
                    float const cx = (v[0][2] + v[1][2] + v[2][2]) / 3, cy = (v[0][0] + v[1][0] + v[2][0]) / 3;
                    if ((cx - px) * (cx - px) + (cy - py) * (cy - py) > pr * pr)
                        return;
                    text += Trinity::StringFormat("{} {} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f}\n", kind, tag,
                        v[0][2], v[0][0], v[0][1], v[1][2], v[1][0], v[1][1], v[2][2], v[2][0], v[2][1]);
                };
                for (std::size_t t = 0; t < g->mesh.solidTris.size() / 3; ++t)
                    add("T", g->mesh.solidTriOrion[t], g->mesh.solidVerts, &g->mesh.solidTris[t * 3]);
                for (std::size_t t = 0; t < g->mesh.liquidTris.size() / 3; ++t)
                    add("W", g->mesh.liquidType[t], g->mesh.liquidVerts, &g->mesh.liquidTris[t * 3]);
                if (!text.empty())
                    if (auto f = Trinity::make_unique_ptr_with_deleter<&::fclose>(fopen(Trinity::StringFormat("{}.g.{}_{}.txt", base, tileX, tileY).c_str(), "w")))
                        fputs(text.c_str(), f.get());
            }
        }

        g->originX = (32 - int(tileY)) * GridSize - GridSize;
        g->originZ = (32 - int(tileX)) * GridSize - GridSize;

        g->minY = 1e9f; g->maxY = -1e9f;
        for (auto const* list : { &g->mesh.solidVerts, &g->mesh.liquidVerts })
            for (std::size_t i = 1; i < list->size(); i += 3)
            {
                g->minY = std::min(g->minY, (*list)[i]);
                g->maxY = std::max(g->maxY, (*list)[i]);
            }

        Bucket(g->mesh.solidVerts, g->mesh.solidTris, g->originX, g->originZ, g->solidBuckets, &g->mesh.solidTriOrion, g->detailed, g->hasModels);
        Bucket(g->mesh.liquidVerts, g->mesh.liquidTris, g->originX, g->originZ, g->liquidBuckets, nullptr, nullptr, nullptr);
        return g;
    }

    struct Layer
    {
        unsigned char* data = nullptr;                       // compressed tile cache layer (dtAlloc'd)
        int size = 0;
    };

    // A jump or drop link, in Recast coordinates: from a (on an edge) to b (where it lands). Kind 0 walks off, 1 jumps, 2 jumps
    // over water (a stream or puddle: routes take these rather than wading or swimming).
    // Link kind: 0 walk off, 1 jump, 2 jump over water; LinkShortcut is or'ed in when walking is about as short (hurry only).
    constexpr uint8 LinkShortcut = 4;
    // Link kind 3: a dive, both ways, between the swim layer of open water and the underwater layer of a passage beside it.
    constexpr uint8 LinkDive = 3;
    // Or'ed into a walk-off when jumping from the same spot also lands safely at the same height: the bot may jump there now
    // and then for fun, the route unchanged.
    constexpr uint8 LinkPlayJump = 8;
    struct Link
    {
        float a[3];
        float b[3];
        uint8 kind;
    };

    struct TileOut
    {
        std::vector<Layer> layers;
        bool fine = false;
        bool tall = false;
        int overflow = 0;                                    // layers taller than 255 height steps (heights would wrap)
        bool layersFailed = false;                           // too many regions for the layer builder at these cells
        bool coarsened = false;                              // a fine tile rebuilt with coarse cells after that
        int objectCells = 0;                                 // cells tagged "on an object"
        int roadCells = 0;                                   // cells tagged road
        std::vector<Link> links;                             // jump and drop links starting in this tile
        int prunedLinks = 0;                                 // links marked as shortcuts (walking is about as short)
        int unsafeLandings = 0;                              // jumps dropped: no safe ground around the landing
        double seconds = 0;
    };

    // A copy of rcBuildHeightfieldLayers with 16-bit region ids (OrionLayers.cpp).
}
bool orionBuildHeightfieldLayers(rcContext* ctx, rcCompactHeightfield& chf, int borderSize, int walkableHeight, rcHeightfieldLayerSet& lset);
namespace
{
    // Builds one Detour tile (dx, dz within the map tile).
    TileOut BuildTile(Geometry const& g, int dx, int dz, int tileX, int tileZ, bool tall = false, bool forceCoarse = false)
    {
        TileOut out;
        int const idx = dx + dz * TilesPerGrid;
        if (g.solidBuckets[idx].empty() && g.liquidBuckets[idx].empty())
            return out;

        out.fine = g.detailed[idx] && !forceCoarse;
        out.coarsened = g.detailed[idx] && forceCoarse;
        out.tall = tall;
        int const cells = out.fine ? FineCells : CoarseCells;
        float const cs = TileSize / cells;
        float const ch = tall ? TallCellHeight : CellHeight;
        int const radius = int(std::ceil(BodyRadius / cs));
        int const climb = int(std::floor(StepHeight / ch));
        int const minHeight = int(std::ceil(MinBodyHeight / ch));
        int const border = std::max(radius + 3, int(std::ceil(LinkReach / cs)) + 2);   // room for jump arcs past the edge

        rcConfig cfg{};
        cfg.cs = cs;
        cfg.ch = ch;
        cfg.walkableSlopeAngle = MaxSlopeDegrees;
        cfg.walkableHeight = minHeight;
        cfg.walkableClimb = climb;
        cfg.walkableRadius = radius;
        cfg.borderSize = border;
        cfg.tileSize = cells;
        cfg.width = cells + border * 2;
        cfg.height = cells + border * 2;
        cfg.maxEdgeLen = int(12.f / cs);
        cfg.maxSimplificationError = 1.3f;
        cfg.minRegionArea = rcSqr(8);
        cfg.mergeRegionArea = rcSqr(20);
        cfg.maxVertsPerPoly = DT_VERTS_PER_POLYGON;
        cfg.detailSampleDist = 2.f;                          // floor heights to within 0.2 yards: enough for floors and ceilings
                                                             // (0.05 cost three quarters of the build time)
        cfg.detailSampleMaxError = 4.f * ch;
        cfg.bmin[0] = g.originX + dx * TileSize - border * cs;
        cfg.bmin[1] = g.minY - 1.f;
        cfg.bmin[2] = g.originZ + dz * TileSize - border * cs;
        cfg.bmax[0] = g.originX + (dx + 1) * TileSize + border * cs;
        cfg.bmax[1] = g.maxY + 1.f;
        cfg.bmax[2] = g.originZ + (dz + 1) * TileSize + border * cs;

        TimedContext ctx(std::getenv("ORION_NAV_TIMES") != nullptr);
        auto const& mesh = g.mesh;

        // This tile's solid triangles, with walkable ones marked by slope and indoor.
        std::vector<int> tris;
        std::vector<int> ceilingTris;                          // terrain and buildings only
        std::vector<int> terrainTris;                          // the ground of the map alone (not buildings or models)
        std::vector<uint8> ceilingAreas;                       // 2 for an indoor building group, 1 otherwise
        std::vector<int> objectTris;                           // walkable tops of small models
        std::vector<uint8> areas;
        float const minNormalY = std::cos(MaxSlopeDegrees / 180.f * 3.14159265f);
        for (int t : g.solidBuckets[idx])
        {
            int const* tri = &mesh.solidTris[t * 3];
            float const* a = &mesh.solidVerts[tri[0] * 3];
            float const* b = &mesh.solidVerts[tri[1] * 3];
            float const* c = &mesh.solidVerts[tri[2] * 3];
            float e0[3], e1[3], n[3];
            rcVsub(e0, b, a);
            rcVsub(e1, c, a);
            rcVcross(n, e0, e1);
            float len = std::sqrt(n[0] * n[0] + n[1] * n[1] + n[2] * n[2]);
            uint8 tag = mesh.solidTriOrion[t];
            bool walkable = len > 0.f && n[1] / len >= minNormalY;
            if (static char const* slopeDump = std::getenv("ORION_SLOPE_DUMP"); slopeDump)
            {
                float bx0, by0, bx1, by1;
                if (std::sscanf(slopeDump, "%f|%f|%f|%f", &bx0, &by0, &bx1, &by1) == 4 && a[2] >= bx0 && a[2] <= bx1 && a[0] >= by0 && a[0] <= by1)
                    std::printf("tri tag %d slope %.1f walk %d  (%.2f %.2f %.2f) (%.2f %.2f %.2f) (%.2f %.2f %.2f)\n", int(mesh.solidTriOrion[t]), len > 0.f ? std::acos(n[1] / len) * 57.2958f : -1.f, int(walkable), a[2], a[0], a[1], b[2], b[0], b[1], c[2], c[0], c[1]);
            }
            tris.insert(tris.end(), tri, tri + 3);
            areas.push_back(walkable ? Code(KindGround, 0, false) : RC_NULL_AREA);
            if (tag == 0)
                terrainTris.insert(terrainTris.end(), tri, tri + 3);
            if ((tag & 3) != 2)
            {
                ceilingTris.insert(ceilingTris.end(), tri, tri + 3);
                ceilingAreas.push_back((tag & 4) ? 2 : 1);
            }
            else if (walkable)
                objectTris.insert(objectTris.end(), tri, tri + 3);
        }

        rcHeightfield* solid = rcAllocHeightfield();
        rcHeightfield* ceiling = nullptr;
        rcHeightfield* objects = nullptr;
        rcCompactHeightfield* chf = rcAllocCompactHeightfield();
        rcHeightfieldLayerSet* lset = rcAllocHeightfieldLayerSet();
        auto cleanup = [&]
        {
            rcFreeHeightField(solid);
            rcFreeHeightField(ceiling);
            rcFreeHeightField(objects);
            rcFreeCompactHeightfield(chf);
            rcFreeHeightfieldLayerSet(lset);
        };

        int const nv = int(mesh.solidVerts.size() / 3);
        if (!rcCreateHeightfield(&ctx, *solid, cfg.width, cfg.height, cfg.bmin, cfg.bmax, cs, ch))
        {
            if (std::getenv("ORION_NAV_TIMES")) std::printf("tile %d,%d of map tile %d,%d: failed at line 376\n", dx, dz, tileX, tileZ);
            cleanup();
            return out;
        }

        if (!tris.empty())
            rcRasterizeTriangles(&ctx, mesh.solidVerts.data(), nv, tris.data(), areas.data(), int(tris.size() / 3), *solid, climb);

        // ORION_NAV_PROBE: that column's solid spans after rasterizing and after each filter, to see where a floor goes.
        auto probeSpans = [&](char const* stage)
        {
            char const* probe = std::getenv("ORION_NAV_PROBE");
            float px, py;
            if (!probe || std::sscanf(probe, "%f %f", &px, &py) != 2)
                return;
            int const ix = int((py - cfg.bmin[0]) / cs), iz = int((px - cfg.bmin[2]) / cs);
            if (ix < border || iz < border || ix >= cfg.width - border || iz >= cfg.height - border)
                return;
            for (rcSpan const* sp = solid->spans[ix + iz * solid->width]; sp; sp = sp->next)
                std::printf("probe %s span z %.2f..%.2f area %u\n", stage, cfg.bmin[1] + sp->smin * ch, cfg.bmin[1] + sp->smax * ch, unsigned(sp->area));
        };
        probeSpans("1-raster");
        rcFilterLowHangingWalkableObstacles(&ctx, climb, *solid);
        probeSpans("2-lowhanging");
        rcFilterLedgeSpans(&ctx, minHeight, climb, *solid);
        probeSpans("3-ledge");
        rcFilterWalkableLowHeightSpans(&ctx, minHeight, *solid);
        probeSpans("4-lowheight");

        // Headroom is measured against terrain and buildings only, without liquid surfaces. The same field says indoor: a spot is
        // indoors when the first surface above it belongs to an indoor building group (Anvilmar's entrance floor is an exterior
        // group, but its walls and ceiling are indoor, and the game counts it as indoors). Open terrain has neither.
        rcHeightfield const* ceilingField = solid;
        bool const ceilingTagged = g.detailed[idx] || !g.liquidBuckets[idx].empty();
        if (ceilingTagged)
        {
            ceiling = rcAllocHeightfield();
            if (rcCreateHeightfield(&ctx, *ceiling, cfg.width, cfg.height, cfg.bmin, cfg.bmax, cs, ch))
            {
                if (!ceilingTris.empty())
                    rcRasterizeTriangles(&ctx, mesh.solidVerts.data(), nv, ceilingTris.data(), ceilingAreas.data(), int(ceilingTris.size() / 3), *ceiling, climb);
                ceilingField = ceiling;
            }
        }

        // The walkable tops of small models on their own, to tell which floor cells are the top of a chair, table or crate.
        if (!objectTris.empty())
        {
            objects = rcAllocHeightfield();
            if (rcCreateHeightfield(&ctx, *objects, cfg.width, cfg.height, cfg.bmin, cfg.bmax, cs, ch))
            {
                std::vector<uint8> ones(objectTris.size() / 3, 1);
                rcRasterizeTriangles(&ctx, mesh.solidVerts.data(), nv, objectTris.data(), ones.data(), int(objectTris.size() / 3), *objects, climb);
            }
            else
            {
                rcFreeHeightField(objects);
                objects = nullptr;
            }
        }

        // Liquid surfaces, rasterized after the filters as the server's generator does: you swim on them. The water is exact (from
        // the client's map files, see LoadExactWater), but a water square is 4 yards wide: at a shore the bank rises out of it, and
        // the surface runs on under the ground there. So water is kept only where the terrain is below its surface, and only
        // where it is deep enough to swim; the bed under swimmable water is no floor to walk on.
        if (!g.liquidBuckets[idx].empty())
        {
            std::vector<int> ltris;
            std::vector<uint8> lareas;
            for (int t : g.liquidBuckets[idx])
            {
                uint8 type = mesh.liquidType[t];
                int kind = type == NAV_AREA_WATER ? KindWater : type == NAV_AREA_MAGMA_SLIME ? KindMagma : -1;
                if (kind < 0)
                    continue;
                ltris.insert(ltris.end(), &mesh.liquidTris[t * 3], &mesh.liquidTris[t * 3] + 3);
                lareas.push_back(Code(kind, 3, false));
            }

            rcHeightfield* liquid = ltris.empty() ? nullptr : rcAllocHeightfield();
            rcHeightfield* terrainField = liquid ? rcAllocHeightfield() : nullptr;
            if (liquid && terrainField && rcCreateHeightfield(&ctx, *liquid, cfg.width, cfg.height, cfg.bmin, cfg.bmax, cs, ch)
                && rcCreateHeightfield(&ctx, *terrainField, cfg.width, cfg.height, cfg.bmin, cfg.bmax, cs, ch))
            {
                rcRasterizeTriangles(&ctx, mesh.liquidVerts.data(), int(mesh.liquidVerts.size() / 3), ltris.data(), lareas.data(),
                    int(ltris.size() / 3), *liquid, climb);
                if (!terrainTris.empty())
                {
                    std::vector<uint8> ones(terrainTris.size() / 3, 1);
                    rcRasterizeTriangles(&ctx, mesh.solidVerts.data(), nv, terrainTris.data(), ones.data(), int(terrainTris.size() / 3),
                        *terrainField, climb);
                }

                int const bank = int(std::ceil(BankRise / ch));
                int const swim = int(std::ceil(SwimDepth / ch));
                for (int col = 0; col < cfg.width * cfg.height; ++col)
                    for (rcSpan const* l = liquid->spans[col]; l; l = l->next)
                    {
                        // Land: the terrain's surface is at or above the water's, by no more than a bank can rise in a square
                        // (a pool in a cave has its mountain far higher above it).
                        bool land = false;
                        for (rcSpan const* s = terrainField->spans[col]; s && !land; s = s->next)
                            land = s->smax >= l->smax && int(s->smax) <= int(l->smax) + bank;

                        int ground = -1;  // the highest solid surface under the water
                        for (rcSpan const* s = solid->spans[col]; s; s = s->next)
                            if (s->smax < l->smax && int(s->smax) > ground)
                                ground = int(s->smax);

                        // Without any floor under it, the water runs under a floor above (a cave whose floor is higher than the
                        // building's water plane): not swimmable.
                        bool const deep = ground >= 0 && int(l->smax) - ground >= swim;
                        if (char const* probe = std::getenv("ORION_NAV_PROBE"))
                        {
                            float px = 0, py = 0;
                            bool const ok = std::sscanf(probe, "%f %f", &px, &py) == 2;
                            int const pix = int((py - cfg.bmin[0]) / cs), piz = int((px - cfg.bmin[2]) / cs);
                            if (ok && pix >= border && piz >= border && pix < cfg.width - border && piz < cfg.height - border && col == pix + piz * cfg.width)
                                std::printf("probe liquid %.2f ground %.2f land %d deep %d\n", cfg.bmin[1] + l->smax * ch,
                                    ground < 0 ? -9999.f : cfg.bmin[1] + ground * ch, int(land), int(deep));
                        }

                        if (land || !deep)
                            continue;  // dry, or shallow enough to wade: the ground under it is the floor

                        // Rock between the bed and the surface (an underwater passage, or an overhang): the bed under it is
                        // swum along under water (KindDive) when the body fits; the surface there is out of reach.
                        int ceil = RC_SPAN_MAX_HEIGHT;
                        int rockTop = -1;
                        for (rcSpan const* s = solid->spans[col]; s; s = s->next)
                        {
                            if (int(s->smin) > ground && int(s->smin) < ceil)
                                ceil = int(s->smin);
                            if (int(s->smax) > rockTop && s->smin > ground)
                                rockTop = int(s->smax);
                        }
                        bool const covered = ceil < int(l->smax);
                        for (rcSpan* s = solid->spans[col]; s; s = s->next)
                            if (s->smax < l->smax)
                                s->area = covered && int(s->smax) == ground && ceil - ground >= minHeight
                                    ? Code(KindDive, 3, false)
                                    : RC_NULL_AREA;  // under swimmable water

                        // The swim layer, at a swimmer's feet: a floating dwarf's feet are SwimDepth under the surface, where
                        // wading ground ends, so it joins the shore. Under rock only where the water rises above the rock.
                        int const feet = int(l->smax) - swim;
                        if (!covered || rockTop + minHeight <= feet)
                            rcAddSpan(&ctx, *solid, col % cfg.width, col / cfg.width, uint16(std::max(0, feet - 1)), uint16(feet), l->area, climb);
                    }
            }

            rcFreeHeightField(liquid);
            rcFreeHeightField(terrainField);
        }

        if (!rcBuildCompactHeightfield(&ctx, minHeight, climb, *solid, *chf) || !rcErodeWalkableArea(&ctx, radius, *chf))
        {
            if (std::getenv("ORION_NAV_TIMES")) std::printf("tile %d,%d of map tile %d,%d: failed at line 441\n", dx, dz, tileX, tileZ);
            cleanup();
            return out;
        }

        // ORION_NAV_PROBE="x y" (WoW coordinates): print that column's ceiling spans and walkable floors, for checking tags.
        if (char const* probe = std::getenv("ORION_NAV_PROBE"))
        {
            float px, py;
            if (std::sscanf(probe, "%f %f", &px, &py) == 2)
            {
                int ix = int((py - cfg.bmin[0]) / cs), iz = int((px - cfg.bmin[2]) / cs);
                if (ix >= border && iz >= border && ix < cfg.width - border && iz < cfg.height - border)
                {
                    for (rcSpan const* s = ceilingField->spans[ix + iz * ceilingField->width]; s; s = s->next)
                        std::printf("probe ceiling span z %.2f..%.2f area %u\n", cfg.bmin[1] + s->smin * ch, cfg.bmin[1] + s->smax * ch, unsigned(s->area));
                    rcCompactCell const& cell = chf->cells[ix + iz * chf->width];
                    for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                        std::printf("probe floor z %.2f area %u\n", cfg.bmin[1] + chf->spans[i].y * ch, unsigned(chf->areas[i]));
                }
            }
        }

        // Headroom band per walkable cell: the gap from the floor to the first terrain or building surface above, anywhere within
        // the body's radius: a plank sloping down beside the column stops the head even when straight up is clear (the wreck on
        // the Zoram Strand). In the columns around, only undersides more than a step above the floor count, so the next tread of
        // a staircase isn't a ceiling. Cells whose floor is the top of a small model are candidates for "on an object".
        float const reachSq = BodyRadius * BodyRadius;
        auto ceilingGap = [&](int x, int z, int floor) -> int
        {
            int gap = RC_SPAN_MAX_HEIGHT;
            for (int dz = -radius; dz <= radius; ++dz)
                for (int dx = -radius; dx <= radius; ++dx)
                {
                    int const nx = x + dx, nz = z + dz;
                    if ((dx || dz) && float(dx * dx + dz * dz) * cs * cs > reachSq)
                        continue;
                    if (nx < 0 || nz < 0 || nx >= ceilingField->width || nz >= ceilingField->height)
                        continue;
                    int const above = (dx || dz) ? floor + climb : floor;
                    for (rcSpan const* s = ceilingField->spans[nx + nz * ceilingField->width]; s; s = s->next)
                        if (int(s->smin) > above)
                        {
                            gap = std::min(gap, int(s->smin) - floor);
                            break;
                        }
                }

            return gap;
        };
        std::vector<uint8> onModel(std::size_t(chf->spanCount), 0);
        for (int z = 0; z < chf->height; ++z)
            for (int x = 0; x < chf->width; ++x)
            {
                rcCompactCell const& cell = chf->cells[x + z * chf->width];
                for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                {
                    uint8 area = chf->areas[i];
                    if (area == RC_NULL_AREA)
                        continue;
                    int code = area - 1;
                    int kind = code & 3;
                    if (kind != KindGround)
                        continue;
                    bool indoor = false;
                    int floor = chf->spans[i].y;
                    for (rcSpan const* s = ceilingField->spans[x + z * ceilingField->width]; s; s = s->next)
                        if (int(s->smin) > floor)
                        {
                            indoor = ceilingTagged && ceiling && s->area == 2;
                            break;
                        }
                    float h = ceilingGap(x, z, floor) * ch;
                    int band = h < HeadroomEdges[0] ? 0 : h < HeadroomEdges[1] ? 1 : h < HeadroomEdges[2] ? 2 : 3;
                    chf->areas[i] = Code(KindGround, band, indoor);

                    if (objects)
                        for (rcSpan const* s = objects->spans[x + z * objects->width]; s; s = s->next)
                            if (std::abs(int(s->smax) - floor) <= 1)
                            {
                                onModel[std::size_t(i)] = 1;
                                break;
                            }
                }
            }

        // A patch of model tops is furniture when every way onto it is a step up of more than ObjectStep (a chair seat, a table);
        // when it joins the floor around it smoothly somewhere it's a walkway (a rug, a plank bridge) and stays an ordinary floor.
        if (objects)
        {
            int const smooth = int(std::ceil(ObjectStep / ch));
            std::vector<int> stack, patch;
            for (int z = 0; z < chf->height; ++z)
                for (int x = 0; x < chf->width; ++x)
                {
                    rcCompactCell const& cell = chf->cells[x + z * chf->width];
                    for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                    {
                        if (onModel[std::size_t(i)] != 1)
                            continue;
                        bool walkway = false;
                        patch.clear();
                        stack.assign(1, i);
                        stack.push_back(x);
                        stack.push_back(z);
                        onModel[std::size_t(i)] = 2;
                        while (!stack.empty())
                        {
                            int cz = stack.back(); stack.pop_back();
                            int cx = stack.back(); stack.pop_back();
                            int ci = stack.back(); stack.pop_back();
                            patch.push_back(ci);
                            rcCompactSpan const& cspan = chf->spans[ci];
                            for (int dir = 0; dir < 4; ++dir)
                            {
                                int con = rcGetCon(cspan, dir);
                                if (con == RC_NOT_CONNECTED)
                                    continue;
                                int nx = cx + rcGetDirOffsetX(dir), nz = cz + rcGetDirOffsetY(dir);
                                int ni = int(chf->cells[nx + nz * chf->width].index) + con;
                                if (chf->areas[ni] == RC_NULL_AREA)
                                    continue;
                                if (onModel[std::size_t(ni)] == 1)
                                {
                                    onModel[std::size_t(ni)] = 2;
                                    stack.push_back(ni);
                                    stack.push_back(nx);
                                    stack.push_back(nz);
                                }
                                else if (onModel[std::size_t(ni)] == 0 && std::abs(int(chf->spans[ni].y) - int(cspan.y)) <= smooth)
                                    walkway = true;
                            }
                        }

                        if (!walkway)
                            for (int pi : patch)
                            {
                                int code = chf->areas[pi] - 1;
                                if ((code & 3) == KindGround)
                                {
                                    chf->areas[pi] = uint8(chf->areas[pi] + 32);
                                    ++out.objectCells;
                                }
                            }
                    }
                }
        }

        // Road: walkable ground outdoors and not on an object, where the client paints road (more than half): code + 64. Routes prefer
        // it (OrionNav), as players keep to roads. Recast's own spans hold only 6 bits of area, so it goes on here, after them.
        if (!RoadDir.empty())
            for (int z = 0; z < chf->height; ++z)
                for (int x = 0; x < chf->width; ++x)
                {
                    rcCompactCell const& cell = chf->cells[x + z * chf->width];
                    for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                    {
                        uint8 const area = chf->areas[i];
                        if (area == RC_NULL_AREA)
                            continue;
                        int const code = area - 1;
                        if ((code & 3) != KindGround || (code & (16 | 32 | 64)))
                            continue;
                        if (RoadAt(cfg.bmin[2] + (float(z) + 0.5f) * cs, cfg.bmin[0] + (float(x) + 0.5f) * cs) >= 128)
                        {
                            chf->areas[i] = uint8(area + 64);
                            ++out.roadCells;
                        }
                    }
                }

        // ORION_NAV_GRID="x y r z0 z1": a map of the tagged floor around a point, one character per cell: '.' no floor between z0 and
        // z1, '#' walkable floor, 'o' floor on an object; rows from north to south, west on the left.
        if (char const* grid = std::getenv("ORION_NAV_GRID"))
        {
            float gx, gy, gr, z0, z1;
            if (std::sscanf(grid, "%f %f %f %f %f", &gx, &gy, &gr, &z0, &z1) == 5)
                for (float wx = gx + gr; wx >= gx - gr; wx -= cs)
                {
                    std::string row;
                    bool any = false;
                    for (float wy = gy + gr; wy >= gy - gr; wy -= cs)
                    {
                        int const ix = int((wy - cfg.bmin[0]) / cs), iz = int((wx - cfg.bmin[2]) / cs);
                        char c = ' ';
                        if (ix >= border && iz >= border && ix < cfg.width - border && iz < cfg.height - border)
                        {
                            any = true;
                            c = '.';
                            rcCompactCell const& cell = chf->cells[ix + iz * chf->width];
                            for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                            {
                                float const z = cfg.bmin[1] + chf->spans[i].y * ch;
                                if (z >= z0 && z <= z1 && chf->areas[i] != RC_NULL_AREA)
                                    c = (chf->areas[i] - 1) & 32 ? 'o' : '#';
                            }
                        }
                        row += c;
                    }
                    if (any)
                        std::printf("grid %d,%d x %.2f %s\n", dx, dz, wx, row.c_str());
                }
        }

        if (char const* probe = std::getenv("ORION_NAV_PROBE"))
        {
            float px, py;
            if (std::sscanf(probe, "%f %f", &px, &py) == 2)
            {
                int ix = int((py - cfg.bmin[0]) / cs), iz = int((px - cfg.bmin[2]) / cs);
                if (ix >= border && iz >= border && ix < cfg.width - border && iz < cfg.height - border)
                {
                    rcCompactCell const& cell = chf->cells[ix + iz * chf->width];
                    for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                        std::printf("probe tagged floor z %.2f code %u (tile %d,%d)\n", cfg.bmin[1] + chf->spans[i].y * ch, unsigned(chf->areas[i]), dx, dz);
                }
            }
        }

        // ORION_NAV_DUMP="x y radius base" (WoW coordinates): write the final floors near that point, with their area codes, to
        // base.f.<tile>.txt for the 3D viewer (tools/orion_navgen/viewer).
        if (char const* dump = std::getenv("ORION_NAV_DUMP"))
        {
            float px, py, pr;
            char base[512];
            if (std::sscanf(dump, "%f %f %f %511s", &px, &py, &pr, base) == 4)
            {
                std::string text;
                for (int iz = border; iz < cfg.height - border; ++iz)
                    for (int ix = border; ix < cfg.width - border; ++ix)
                    {
                        float const wx = cfg.bmin[2] + (iz + 0.5f) * cs, wy = cfg.bmin[0] + (ix + 0.5f) * cs;
                        if ((wx - px) * (wx - px) + (wy - py) * (wy - py) > pr * pr)
                            continue;
                        rcCompactCell const& cell = chf->cells[ix + iz * chf->width];
                        for (int i = int(cell.index), n = int(cell.index + cell.count); i < n; ++i)
                            if (chf->areas[i] != RC_NULL_AREA)
                                text += Trinity::StringFormat("F {:.2f} {:.2f} {:.2f} {} {:.3f}\n", wx, wy, cfg.bmin[1] + chf->spans[i].y * ch,
                                    unsigned(chf->areas[i]), cs);
                    }

                if (!text.empty())
                    if (auto f = Trinity::make_unique_ptr_with_deleter<&::fclose>(fopen(Trinity::StringFormat("{}.f.{}_{}_{}_{}.txt", base, tileX, tileZ, dx, dz).c_str(), "w")))
                        fputs(text.c_str(), f.get());
            }
        }

        // Jump and drop links: from every walkable edge cell, in 8 directions, a walk-off and a running jump are simulated with
        // the client's measured movement (run 7 yd/s, jump peak 1.64, 0.825 s in the air on flat ground). An arc that clears
        // everything solid with the body's height and lands on walkable ground (not furniture, not water) becomes a link: a drop
        // off a balustrade or ledge, a jump up onto a ledge, a jump over a gap or a railing.
        {
            float const g = 2.f * JumpPeak / ((JumpAirtime / 2.f) * (JumpAirtime / 2.f));
            float const jumpSpeed = g * JumpAirtime / 2.f;
            int const w = chf->width, h = chf->height;
            float const ox = chf->bmin[0], oy = chf->bmin[1], oz = chf->bmin[2];
            int const dirs[8][2] = {{1, 0}, {1, 1}, {0, 1}, {-1, 1}, {-1, 0}, {-1, -1}, {0, -1}, {1, -1}};

            // Whether ground at height fy lies under water (a water surface up to 2.5 yards above it): a lake or pool bed, where
            // a jump would neither start nor land.
            auto submerged = [&](int cx, int cz, float fy) -> bool
            {
                if (cx < 0 || cz < 0 || cx >= w || cz >= h)
                    return false;
                rcCompactCell const& c = chf->cells[cx + cz * w];
                for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                {
                    uint8 const a = chf->areas[i];
                    float const wy = oy + chf->spans[i].y * ch;
                    if (a != RC_NULL_AREA && ((a - 1) & 3) == KindWater && wy > fy + 0.05f && wy <= fy + 2.5f)
                        return true;
                }

                return false;
            };

            // The walkable floor in a column within 'tol' of y, or NaN.
            auto floorAt = [&](int cx, int cz, float y, float tol, bool landing) -> float
            {
                if (cx < 0 || cz < 0 || cx >= w || cz >= h)
                    return std::numeric_limits<float>::quiet_NaN();
                rcCompactCell const& c = chf->cells[cx + cz * w];
                for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                {
                    uint8 const a = chf->areas[i];
                    if (a == RC_NULL_AREA)
                        continue;
                    // Landings: ground, or the swim layer of deep water (falling into it does no damage).
                    if (landing && ((((a - 1) & 3) != KindGround && ((a - 1) & 3) != KindWater) || ((a - 1) & 32)))
                        continue;
                    float const fy = oy + chf->spans[i].y * ch;
                    if (std::fabs(fy - y) <= tol && !(landing && submerged(cx, cz, fy)))
                        return fy;
                }

                return std::numeric_limits<float>::quiet_NaN();
            };

            // Whether a column has a water surface from 3 yards below y up to half a yard above it (what a jump passes over).
            auto waterAt = [&](int cx, int cz, float y) -> bool
            {
                if (cx < 0 || cz < 0 || cx >= w || cz >= h)
                    return false;
                rcCompactCell const& c = chf->cells[cx + cz * w];
                for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                {
                    uint8 const a = chf->areas[i];
                    float const fy = oy + chf->spans[i].y * ch;
                    if (a != RC_NULL_AREA && ((a - 1) & 3) == KindWater && fy > y - 3.f && fy < y + 0.5f)
                        return true;
                }

                return false;
            };

            // The highest solid top in a column that the body ([feet, feet + LinkBodyHeight]) overlaps, or NaN when clear.
            // Outside the field counts as blocked (unknown).
            auto hit = [&](float px, float pz, float feet, bool& outside) -> float
            {
                int const cx = int(std::floor((px - ox) / cs)), cz = int(std::floor((pz - oz) / cs));
                outside = cx < 0 || cz < 0 || cx >= w || cz >= h;
                if (outside)
                    return std::numeric_limits<float>::quiet_NaN();
                float top = std::numeric_limits<float>::quiet_NaN();
                for (rcSpan const* s = solid->spans[cx + cz * w]; s; s = s->next)
                {
                    float const lo = oy + s->smin * ch, hi = oy + s->smax * ch;
                    if (hi > feet + 0.01f && lo < feet + LinkBodyHeight && !(hi <= top))
                        top = hi;
                }

                return top;
            };

            std::unordered_map<uint64, bool> seen;
            // ORION_NAV_LINKDEBUG="x y": for take-off cells within 0.3 yards of that WoW point, what happened to each direction.
            float dbgX = 0.f, dbgY = 0.f;
            bool const dbgOn = std::getenv("ORION_NAV_LINKDEBUG") && std::sscanf(std::getenv("ORION_NAV_LINKDEBUG"), "%f %f", &dbgX, &dbgY) == 2;
            for (int z = border; z < h - border; ++z)
                for (int x = border; x < w - border; ++x)
                {
                    rcCompactCell const& c = chf->cells[x + z * w];
                    for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                    {
                        uint8 const a = chf->areas[i];
                        if (a == RC_NULL_AREA || ((a - 1) & 3) != KindGround || ((a - 1) & 32))
                            continue;
                        float const y0 = oy + chf->spans[i].y * ch;
                        if (submerged(x, z, y0))
                            continue;  // a pool bed: no jumping from under water
                        // Wading ground level with the swim layer beside it (a pool's edge): there we swim, and a jump from the
                        // water is a weak hop (measured: 1.3 yards short of the plan). Out of the water is by wading.
                        bool wading = false;
                        int const wr = std::max(1, int(1.f / cs));  // within a yard
                        for (int dz = -wr; dz <= wr && !wading; ++dz)
                            for (int dx = -wr; dx <= wr && !wading; ++dx)
                            {
                                if (x + dx < 0 || z + dz < 0 || x + dx >= w || z + dz >= h)
                                    continue;
                                rcCompactCell const& nc = chf->cells[(x + dx) + (z + dz) * w];
                                for (int j = int(nc.index), m = int(nc.index + nc.count); j < m && !wading; ++j)
                                    wading = chf->areas[j] != RC_NULL_AREA && ((chf->areas[j] - 1) & 3) == KindWater
                                        && std::fabs(oy + chf->spans[j].y * ch - y0) < 0.6f;
                            }
                        if (wading)
                            continue;
                        float const x0 = ox + (x + 0.5f) * cs, z0 = oz + (z + 0.5f) * cs;
                        bool const dbg = dbgOn && std::fabs(z0 - dbgX) < 0.3f && std::fabs(x0 - dbgY) < 0.3f;
                        for (int d = 0; d < 8; ++d)
                        {
                            // Only outward: the floor runs out somewhere within a yard on in this direction (furniture tops don't
                            // count). Not just two cells on: a railing's top a step higher is floor for those cells, and straight
                            // across a railing then looked like no edge at all, leaving only diagonal jumps over it.
                            bool edge = false;
                            for (int k = 2; k <= std::max(2, int(1.f / cs)) && !edge; ++k)
                                edge = std::isnan(floorAt(x + dirs[d][0] * k, z + dirs[d][1] * k, y0, StepHeight, true));
                            if (!edge)
                            {
                                if (dbg)
                                    std::printf("linkdebug (%.2f %.2f %.2f) dir %d,%d: not an edge (floor for a yard on)\n", z0, x0, y0, dirs[d][0], dirs[d][1]);
                                continue;
                            }

                            float const len = std::sqrt(float(dirs[d][0] * dirs[d][0] + dirs[d][1] * dirs[d][1]));
                            float const ux = dirs[d][0] / len, uz = dirs[d][1] / len;
                            // Walk off from the edge; jump from the edge or after a run-up of up to 1.5 yards (a railing is jumped
                            // from a step or two back, not from right against it).
                            bool settled = false;
                            int walkIdx = -1;  // a walk-off made here: then only a jump from the same spot is tried, as a playful one
                            for (int attempt = 0; attempt < 5 && !settled; ++attempt)
                            {
                                if (walkIdx >= 0 && attempt > 1)
                                    break;
                                int const mode = attempt == 0 ? 0 : 1;
                                float const back = attempt == 0 ? 0.f : (attempt - 1) * 0.5f;
                                float const tx = x0 - ux * back, tz = z0 - uz * back;
                                {
                                    // A yard of floor behind the take-off: not the top of a railing or a thin ledge, which is
                                    // too small to stay in the run-time mesh.
                                    float const rx = tx - ux * 1.f, rz = tz - uz * 1.f;
                                    int const bx = int(std::floor((rx - ox) / cs)), bz = int(std::floor((rz - oz) / cs));
                                    if (std::isnan(floorAt(bx, bz, y0, 0.3f, true)))
                                    {
                                        if (dbg)
                                            std::printf("linkdebug (%.2f %.2f) dir %d,%d back %.1f: no yard of floor behind\n", z0, x0, dirs[d][0], dirs[d][1], back);
                                        break;
                                    }
                                }

                                if (back > 0.f)
                                {
                                    int const bx = int(std::floor((tx - ox) / cs)), bz = int(std::floor((tz - oz) / cs));
                                    if (std::isnan(floorAt(bx, bz, y0, 0.3f, true)))
                                    {
                                        if (dbg)
                                            std::printf("linkdebug (%.2f %.2f) dir %d,%d back %.1f: no floor for the run-up\n", z0, x0, dirs[d][0], dirs[d][1], back);
                                        break;  // no floor for that run-up
                                    }
                                }

                                float const vy = mode == 1 ? jumpSpeed : 0.f;
                                float const dt = 0.5f * cs / RunSpeed;
                                float prevFeet = y0;
                                // Walking off steps up onto anything within step height on the way (a low railing or lip: the
                                // game walks you over it and off the far side), then falls from there.
                                float baseY = y0, t0 = 0.f;
                                bool gap = false, done = false, overWater = false;
                                for (float t = dt; t < 3.f && !done; t += dt)
                                {
                                    float const dist = RunSpeed * t;
                                    float const feet = mode == 1 ? y0 + vy * t - 0.5f * g * t * t : baseY - 0.5f * g * (t - t0) * (t - t0);
                                    // Beyond LinkReach, or past a safe fall, only a landing in deep water counts (checked at the
                                    // landing): a long fall into water carries further forward.
                                    if (dist > WaterReach + back || feet < y0 - WaterFall)
                                    {
                                        if (dbg)
                                            std::printf("linkdebug (%.2f %.2f) dir %d,%d mode %d back %.1f: no landing within reach\n", z0, x0, dirs[d][0], dirs[d][1], mode, back);
                                        break;
                                    }
                                    float const px = tx + ux * dist, pz = tz + uz * dist;
                                    // The body's centre and both sides.
                                    float top = std::numeric_limits<float>::quiet_NaN();
                                    for (float side : {0.f, -BodyRadius, BodyRadius})
                                    {
                                        bool outside = false;
                                        float const t2 = hit(px - uz * side, pz + ux * side, feet, outside);
                                        if (outside)
                                        {
                                            done = true;
                                            break;
                                        }

                                        if (!std::isnan(t2) && !(t2 <= top))
                                            top = t2;
                                    }

                                    if (done)
                                        break;
                                    int const cx = int(std::floor((px - ox) / cs)), cz = int(std::floor((pz - oz) / cs));
                                    if (waterAt(cx, cz, y0))
                                        overWater = true;
                                    if (std::isnan(floorAt(cx, cz, y0, StepHeight, true)))
                                        gap = true;
                                    if (std::isnan(top))
                                    {
                                        prevFeet = feet;
                                        continue;
                                    }

                                    // Walking off: something no higher than a step above the floor we left is stepped onto.
                                    if (mode == 0 && top >= baseY - 0.05f && top - y0 <= StepHeight)
                                    {
                                        baseY = top;
                                        t0 = t;
                                        prevFeet = top;
                                        continue;
                                    }

                                    // Touching something: a landing if falling onto its top, otherwise the arc is blocked.
                                    done = true;
                                    bool const falling = feet < prevFeet;
                                    if (!falling || top > prevFeet + 0.05f || top < feet - 0.3f)
                                    {
                                        if (dbg)
                                            std::printf("linkdebug (%.2f %.2f) dir %d,%d mode %d back %.1f: arc blocked at (%.2f %.2f) %.1f yd out, feet %.2f top %.2f\n", z0, x0, dirs[d][0], dirs[d][1], mode, back, pz, px, dist, feet, top);
                                        break;
                                    }
                                    float const land = floorAt(cx, cz, top, 2.f * ch, true);
                                    bool intoWater = false;  // the landing is the swim layer of deep water
                                    if (!std::isnan(land) && cx >= 0 && cz >= 0 && cx < w && cz < h)
                                    {
                                        rcCompactCell const& lc = chf->cells[cx + cz * w];
                                        for (int li = int(lc.index), ln = int(lc.index + lc.count); li < ln; ++li)
                                            intoWater = intoWater || (chf->areas[li] != RC_NULL_AREA && ((chf->areas[li] - 1) & 3) == KindWater
                                                && std::fabs(oy + chf->spans[li].y * ch - land) < 0.05f);
                                    }
                                    if (std::isnan(land) || (std::fabs(land - y0) <= StepHeight && !gap) || dist < back + 0.6f
                                        || ((y0 - land > SafeFall || dist > LinkReach + back) && !intoWater))
                                    {
                                        if (dbg)
                                            std::printf("linkdebug (%.2f %.2f) dir %d,%d mode %d back %.1f: landing at (%.2f %.2f) refused (land %.2f gap %d dist %.1f)\n", z0, x0, dirs[d][0], dirs[d][1], mode, back, pz, px, land, int(gap), dist);
                                        break;
                                    }

                                    // Timing and lining up are never exact: measured link jumps (Anvilmar railing, run-up and
                                    // close watch) landed 0.2 to 0.6 yards long and 0.4 to 0.5 to the side. A link is kept only
                                    // when the ground around its landing, from 0.4 short to 0.8 long and 0.5 either side, is
                                    // landing ground (not furniture or water) within half a yard of the landing's height.
                                    {
                                        float ux = px - tx, uz = pz - tz;
                                        float const ul = std::sqrt(ux * ux + uz * uz);
                                        if (ul > 0.01f)
                                        {
                                            ux /= ul;
                                            uz /= ul;
                                        }
                                        bool safe = true;
                                        for (float u = -0.4f; u <= 0.81f && safe; u += 0.2f)
                                            for (float v = -0.5f; v <= 0.51f && safe; v += 0.25f)
                                            {
                                                float const qx = px + ux * u - uz * v, qz = pz + uz * u + ux * v;
                                                if (std::isnan(floorAt(int(std::floor((qx - ox) / cs)), int(std::floor((qz - oz) / cs)), land, 0.5f, true)))
                                                    safe = false;
                                            }
                                        if (!safe)
                                        {
                                            if (dbg)
                                                std::printf("linkdebug (%.2f %.2f) dir %d,%d mode %d back %.1f: unsafe landing zone at (%.2f %.2f %.2f)\n", z0, x0, dirs[d][0], dirs[d][1], mode, back, pz, px, land);
                                            ++out.unsafeLandings;
                                            break;
                                        }
                                    }

                                    Link link;
                                    link.a[0] = tx; link.a[1] = y0; link.a[2] = tz;
                                    link.b[0] = px; link.b[1] = land; link.b[2] = pz;
                                    link.kind = uint8(mode == 1 && overWater ? 2 : mode);
                                    // One link per 1.5-yard start bucket, direction, landing height bucket and kind: edges are long.
                                    auto bucket = [](float v) { return uint64(int64(std::floor(v / 1.5f)) & 0xFFF); };
                                    uint64 const key = bucket(tx) | bucket(tz) << 12 | bucket(y0) << 24 | uint64(d) << 36
                                        | uint64(int64(std::floor(land / 1.5f)) & 0xFFF) << 40 | uint64(mode) << 63;
                                    if (walkIdx >= 0)
                                    {
                                        // The jump from the walk-off's take-off lands safely: mark the walk-off, add no link.
                                        if (!overWater && std::fabs(land - out.links[walkIdx].b[1]) < 0.5f)
                                            out.links[walkIdx].kind = uint8(out.links[walkIdx].kind | LinkPlayJump);
                                        settled = true;
                                        continue;
                                    }

                                    bool const added = seen.emplace(key, true).second;
                                    if (added)
                                        out.links.push_back(link);
                                    if (dbg)
                                        std::printf("linkdebug (%.2f %.2f) dir %d,%d mode %d back %.1f: LINK to (%.2f %.2f %.2f)\n", z0, x0, dirs[d][0], dirs[d][1], mode, back, pz, px, land);
                                    if (added && mode == 0)
                                        walkIdx = int(out.links.size()) - 1;
                                    else
                                        settled = true;  // a duplicate of a link already made settles this direction too
                                }
                            }
                        }
                    }
                }
        }

        // Shortcuts: a jump whose landing can be walked to within max(1.5 x its length, its length + 4 yards) over walkable
        // ground (furniture tops excluded) saves only a few steps: a hop over a table, a plinth or a rail corner. It gets
        // LinkShortcut, which only hurried routes use (like furniture tops); a calm bot walks around. A walk-off or jump that
        // walking can't match that soon (down off a balustrade, up a ledge, across a gap) stays a normal link.
        {
            int const w = chf->width, h = chf->height;
            float const ox = chf->bmin[0], oy = chf->bmin[1], oz = chf->bmin[2];
            auto spanAt = [&](float px, float py, float pz) -> int
            {
                int const cx = int(std::floor((px - ox) / cs)), cz = int(std::floor((pz - oz) / cs));
                if (cx < 0 || cz < 0 || cx >= w || cz >= h)
                    return -1;
                rcCompactCell const& c = chf->cells[cx + cz * w];
                int best = -1;
                float bestD = 0.5f;
                for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                {
                    float const d = std::fabs(oy + chf->spans[i].y * ch - py);
                    if (chf->areas[i] != RC_NULL_AREA && d < bestD)
                        best = i, bestD = d;
                }

                return best;
            };
            auto walkable = [&](int i) { uint8 const a = chf->areas[i]; return a != RC_NULL_AREA && !((a - 1) & 32); };

            std::vector<float> dist(std::size_t(chf->spanCount), std::numeric_limits<float>::infinity());
            std::vector<int> touched;
            std::vector<int> cellOf(std::size_t(chf->spanCount));
            for (int z = 0; z < h; ++z)
                for (int x = 0; x < w; ++x)
                {
                    rcCompactCell const& c = chf->cells[x + z * w];
                    for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                        cellOf[std::size_t(i)] = x + z * w;
                }

            std::vector<Link> kept;  // all links, the shortcuts marked
            kept.reserve(out.links.size());
            for (Link l : out.links)
            {
                float const len = std::hypot(l.b[0] - l.a[0], l.b[2] - l.a[2]);
                float const budget = std::max(1.5f * len, len + 4.f) / cs;  // in cells
                int const from = spanAt(l.a[0], l.a[1], l.a[2]), to = spanAt(l.b[0], l.b[1], l.b[2]);
                bool shortWalk = false;
                if (from >= 0 && to >= 0 && walkable(from))
                {
                    using Item = std::pair<float, int>;
                    std::priority_queue<Item, std::vector<Item>, std::greater<Item>> open;
                    dist[std::size_t(from)] = 0.f;
                    touched.push_back(from);
                    open.emplace(0.f, from);
                    while (!open.empty())
                    {
                        auto [d, i] = open.top();
                        open.pop();
                        if (d > dist[std::size_t(i)])
                            continue;
                        if (i == to)
                        {
                            shortWalk = true;
                            break;
                        }
                        rcCompactSpan const& s = chf->spans[i];
                        int const cx = cellOf[std::size_t(i)] % w, cz = cellOf[std::size_t(i)] / w;
                        for (int dir = 0; dir < 4; ++dir)
                        {
                            int const con = rcGetCon(s, dir);
                            if (con == RC_NOT_CONNECTED)
                                continue;
                            int const nx = cx + rcGetDirOffsetX(dir), nz = cz + rcGetDirOffsetY(dir);
                            int const ni = int(chf->cells[nx + nz * w].index) + con;
                            if (!walkable(ni))
                                continue;
                            float const nd = d + 1.f;
                            if (nd <= budget && nd < dist[std::size_t(ni)])
                            {
                                if (std::isinf(dist[std::size_t(ni)]))
                                    touched.push_back(ni);
                                dist[std::size_t(ni)] = nd;
                                open.emplace(nd, ni);
                            }
                            // The diagonal through this neighbour (8-way walking, so a corner costs 1.41 cells, not 2).
                            rcCompactSpan const& ns = chf->spans[ni];
                            int const dir2 = (dir + 1) & 3, con2 = rcGetCon(ns, dir2);
                            if (con2 == RC_NOT_CONNECTED)
                                continue;
                            int const mx = nx + rcGetDirOffsetX(dir2), mz = nz + rcGetDirOffsetY(dir2);
                            int const mi = int(chf->cells[mx + mz * w].index) + con2;
                            float const md = d + 1.41421f;
                            if (walkable(mi) && md <= budget && md < dist[std::size_t(mi)])
                            {
                                if (std::isinf(dist[std::size_t(mi)]))
                                    touched.push_back(mi);
                                dist[std::size_t(mi)] = md;
                                open.emplace(md, mi);
                            }
                        }
                    }
                    for (int t : touched)
                        dist[std::size_t(t)] = std::numeric_limits<float>::infinity();
                    touched.clear();
                }
                if (shortWalk)
                    l.kind = uint8(l.kind | LinkShortcut);
                kept.push_back(l);
            }
            for (Link const& k : kept)
                out.prunedLinks += (k.kind & LinkShortcut) ? 1 : 0;
            out.links.swap(kept);

            // Dives: from the underwater layer of a passage up to the swim layer of the open water beside it, both ways.
            std::unordered_map<uint64, bool> seenDive;
            auto diveBucket = [](float v) { return uint64(int64(std::floor(v / 1.5f)) & 0xFFF); };
            for (int z = 1; z < h - 1; ++z)
                for (int x = 1; x < w - 1; ++x)
                {
                    rcCompactCell const& c = chf->cells[x + z * w];
                    for (int i = int(c.index), n = int(c.index + c.count); i < n; ++i)
                    {
                        uint8 const a = chf->areas[i];
                        // From the underwater layer, or a floor under water inside a model (a passage in a WMO, whose
                        // water the terrain's liquid doesn't cover): either lies a yard or more under a swim layer beside it.
                        if (a == RC_NULL_AREA || (((a - 1) & 3) != KindDive && ((a - 1) & 3) != KindGround))
                            continue;
                        float const by = oy + chf->spans[i].y * ch;
                        // Erosion trims the passage floor back by the body radius from its mouth, so look a little further.
                        int const reach = int(std::ceil(BodyRadius / cs)) + 2;
                        for (int dz = -reach; dz <= reach; ++dz)
                            for (int dx = -reach; dx <= reach; ++dx)
                            {
                                if (x + dx < 0 || z + dz < 0 || x + dx >= w || z + dz >= h)
                                    continue;
                                rcCompactCell const& nc = chf->cells[(x + dx) + (z + dz) * w];
                                for (int j = int(nc.index), m = int(nc.index + nc.count); j < m; ++j)
                                {
                                    uint8 const b = chf->areas[j];
                                    float const wy = oy + chf->spans[j].y * ch;
                                    if (b == RC_NULL_AREA || ((b - 1) & 3) != KindWater || wy < by + 1.f)
                                        continue;
                                    Link link;
                                    link.a[0] = ox + (x + 0.5f) * cs; link.a[1] = by; link.a[2] = oz + (z + 0.5f) * cs;
                                    link.b[0] = ox + (x + dx + 0.5f) * cs; link.b[1] = wy; link.b[2] = oz + (z + dz + 0.5f) * cs;
                                    link.kind = LinkDive;
                                    uint64 const key = diveBucket(link.a[0]) | diveBucket(link.a[2]) << 12 | diveBucket(by) << 24
                                        | diveBucket(wy) << 36;
                                    if (seenDive.emplace(key, true).second)
                                        out.links.push_back(link);
                                }
                            }
                    }
                }
        }

        // ORION_NAV_DUMP: this tile's jump and drop links near the point, for the 3D viewer (L <kind> start landing, WoW
        // coordinates; kind 0 walk-off, 1 jump, 2 jump over water).
        if (char const* dump = std::getenv("ORION_NAV_DUMP"))
        {
            float px, py, pr;
            char base[512];
            if (std::sscanf(dump, "%f %f %f %511s", &px, &py, &pr, base) == 4)
            {
                std::string text;
                for (Link const& l : out.links)
                    if ((l.a[2] - px) * (l.a[2] - px) + (l.a[0] - py) * (l.a[0] - py) <= pr * pr)
                        text += Trinity::StringFormat("L {} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f} {:.2f}\n", unsigned(l.kind), l.a[2], l.a[0], l.a[1],
                            l.b[2], l.b[0], l.b[1]);
                if (!text.empty())
                    if (auto f = Trinity::make_unique_ptr_with_deleter<&::fclose>(fopen(Trinity::StringFormat("{}.l.{}_{}_{}_{}.txt", base, tileX, tileZ, dx, dz).c_str(), "w")))
                        fputs(text.c_str(), f.get());
            }
        }

        // Height layers for the tile cache, compressed. Orion builds the polygons from them at run time, with live objects added.
        if (!orionBuildHeightfieldLayers(&ctx, *chf, border, minHeight, *lset))
        {
            out.layersFailed = true;  // too many regions for one layer set (over 254): the caller retries with coarser cells
            cleanup();
            return out;
        }

        ZlibCompressor comp;
        for (int li = 0; li < lset->nlayers; ++li)
        {
            rcHeightfieldLayer const& layer = lset->layers[li];
            if (layer.hmax - layer.hmin >= 255)
            {
                ++out.overflow;
                if (std::getenv("ORION_NAV_TIMES"))
                    std::printf("tall layer: tile %d,%d layer %d, %.1f yards (WoW x %.1f..%.1f, y %.1f..%.1f)\n", dx, dz, li, (layer.hmax - layer.hmin) * ch,
                        layer.bmin[2], layer.bmax[2], layer.bmin[0], layer.bmax[0]);
            }

            dtTileCacheLayerHeader header{};
            header.magic = DT_TILECACHE_MAGIC;
            header.version = DT_TILECACHE_VERSION;
            header.tx = tileX;
            header.ty = tileZ;
            header.tlayer = li;
            rcVcopy(header.bmin, layer.bmin);
            rcVcopy(header.bmax, layer.bmax);
            header.width = (unsigned char)layer.width;
            header.height = (unsigned char)layer.height;
            header.minx = (unsigned char)layer.minx;
            header.maxx = (unsigned char)layer.maxx;
            header.miny = (unsigned char)layer.miny;
            header.maxy = (unsigned char)layer.maxy;
            header.hmin = (unsigned short)layer.hmin;
            header.hmax = (unsigned short)layer.hmax;

            Layer l;
            if (dtStatusSucceed(dtBuildTileCacheLayer(&comp, &header, layer.heights, layer.areas, layer.cons, &l.data, &l.size)))
                out.layers.push_back(l);
        }

        cleanup();
        return out;
    }

    bool WriteParams(std::string const& outDir, uint32 mapId)
    {
        dtNavMeshParams p{};
        p.orig[0] = -32 * GridSize;
        p.orig[1] = 0.f;
        p.orig[2] = -32 * GridSize;
        p.tileWidth = TileSize;
        p.tileHeight = TileSize;
        p.maxTiles = 1 << 17;                                // tiles loaded at once (a map tile has up to 1024 plus layers)
        p.maxPolys = 1 << 16;
        char name[64];
        std::snprintf(name, sizeof(name), "/%04u.onav", mapId);
        FILE* f = std::fopen((outDir + name).c_str(), "wb");
        if (!f)
            return false;
        std::fwrite(&Magic, 4, 1, f);
        std::fwrite(&Version, 4, 1, f);
        std::fwrite(&p, sizeof(p), 1, f);
        for (int cache = 0; cache < 4; ++cache)
        {
            dtTileCacheParams const cp = CacheParams(cache);
            std::fwrite(&cp, sizeof(cp), 1, f);
        }
        std::fclose(f);
        return true;
    }
}

int main(int argc, char** argv)
{
    if (argc < 3)
    {
        std::fprintf(stderr, "usage: orion_navgen <map> <tileX,tileY>[;<tileX,tileY>...] [--threads N] [--input dir] [--out dir]\n");
        return 1;
    }

    uint32 mapId = uint32(std::atoi(argv[1]));
    std::vector<std::pair<int, int>> grids;
    {
        std::string list = argv[2];
        std::size_t pos = 0;
        while (pos < list.size())
        {
            std::size_t end = list.find(';', pos);
            std::string item = list.substr(pos, end == std::string::npos ? std::string::npos : end - pos);
            int x, y;
            if (std::sscanf(item.c_str(), "%d,%d", &x, &y) == 2)
                grids.emplace_back(x, y);
            if (end == std::string::npos)
                break;
            pos = end + 1;
        }
    }

    unsigned threads = std::max(1u, std::thread::hardware_concurrency());
    std::string input = ".", outDir = "orion-nav";
    for (int i = 3; i + 1 < argc; i += 2)
    {
        if (!std::strcmp(argv[i], "--threads"))
            threads = std::max(1, std::atoi(argv[i + 1]));
        else if (!std::strcmp(argv[i], "--input"))
            input = argv[i + 1];
        else if (!std::strcmp(argv[i], "--out"))
            outDir = argv[i + 1];
    }

    try
    {
        LoadDb2(input + "/dbc/enUS");
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error loading DB2: %s\n", e.what());
        return 2;
    }

    MMAP::CreateVMapManager = &CreateVMapManager;
    std::error_code ec;
    std::filesystem::create_directories(outDir, ec);
    if (!WriteParams(outDir, mapId))
    {
        std::fprintf(stderr, "cannot write to %s\n", outDir.c_str());
        return 3;
    }

    // Water comes from the exact water files, not the server's .map files (which keep it per square but heights per corner).
    WaterDir = input + "/orion-water/maps";
    if (!std::filesystem::exists(WaterDir))
    {
        std::fprintf(stderr, "no exact water in %s: run mapextractor -e 1 -W 1 -o <input>/orion-water first\n", WaterDir.c_str());
        return 4;
    }

    // Roads come from the fine road masks; without them nothing is tagged road.
    RoadMapId = mapId;
    if (std::filesystem::exists(input + "/orion-road/maps"))
        RoadDir = input + "/orion-road/maps";
    else
        std::printf("no road masks in %s/orion-road/maps (mapextractor -e 1 -R 1 -L <listfile>): no road tagged\n", input.c_str());

    MMAP::TerrainBuilder terrain(input, true);
    std::printf("map %u, %zu map tiles, %u threads\n", mapId, grids.size(), threads);
    auto start = std::chrono::steady_clock::now();

    // One job per Detour tile across all map tiles, so threads flow from one map tile into the next instead of waiting for a
    // map tile's slowest piece. A loader keeps up to LoadAhead map tiles of geometry ready; a map tile is written and freed as
    // soon as its last Detour tile is done.
    constexpr std::size_t LoadAhead = 3;

    struct Slot
    {
        std::unique_ptr<Geometry> geo;
        bool loaded = false;
        std::vector<TileOut> results = std::vector<TileOut>(PerGrid);
        std::atomic<int> remaining{ PerGrid };
        std::chrono::steady_clock::time_point begin;
    };

    std::size_t const n = grids.size();
    std::vector<std::unique_ptr<Slot>> slots;
    for (std::size_t i = 0; i < n; ++i)
        slots.push_back(std::make_unique<Slot>());

    std::mutex m, printLock;
    std::condition_variable cv;
    std::size_t finished = 0;
    bool const times = std::getenv("ORION_NAV_TIMES") != nullptr;

    std::thread loader([&]
    {
        for (std::size_t gi = 0; gi < n; ++gi)
        {
            {
                std::unique_lock l(m);
                cv.wait(l, [&] { return gi < finished + LoadAhead; });
            }

            auto geo = LoadGeometry(terrain, mapId, uint32(grids[gi].first), uint32(grids[gi].second));
            {
                std::lock_guard l(m);
                slots[gi]->geo = std::move(geo);
                slots[gi]->loaded = true;
                slots[gi]->begin = std::chrono::steady_clock::now();
            }
            cv.notify_all();
        }
    });

    auto write = [&](std::size_t gi)
    {
        Slot& s = *slots[gi];
        int const tileX = grids[gi].first, tileY = grids[gi].second;
        uint32 count = 0;
        int tiles = 0, fine = 0, overflow = 0, objectCells = 0, roadCells = 0, tallTiles = 0, coarsened = 0, failed = 0, links = 0, waterLinks = 0, prunedLinks = 0, unsafeLandings = 0;
        long long bytes = 0;
        double cpu = 0, worst = 0;
        for (auto const& r : s.results)
        {
            cpu += r.seconds;
            worst = std::max(worst, r.seconds);
            overflow += r.overflow;
            tallTiles += r.tall ? 1 : 0;
            coarsened += r.coarsened ? 1 : 0;
            failed += r.layersFailed ? 1 : 0;
            objectCells += r.objectCells;
            roadCells += r.roadCells;
            links += int(r.links.size());
            prunedLinks += r.prunedLinks;
            unsafeLandings += r.unsafeLandings;
            for (auto const& k : r.links)
                if ((k.kind & 3) == 2)
                {
                    ++waterLinks;
                    if (std::getenv("ORION_NAV_WATERLINKS"))
                        std::printf("water jump from %.1f %.1f %.1f to %.1f %.1f %.1f\n", k.a[2], k.a[0], k.a[1], k.b[2], k.b[0], k.b[1]);
                }
            if (!r.layers.empty())
            {
                ++tiles;
                fine += r.fine ? 1 : 0;
            }
            for (auto const& l : r.layers)
            {
                ++count;
                bytes += l.size;
            }
        }

        if (count > 0)
        {
            char name[64];
            std::snprintf(name, sizeof(name), "/%04u_%02d_%02d.otile", mapId, tileX, tileY);
            if (FILE* f = std::fopen((outDir + name).c_str(), "wb"))
            {
                std::fwrite(&Magic, 4, 1, f);
                std::fwrite(&Version, 4, 1, f);
                std::fwrite(&count, 4, 1, f);
                for (auto const& r : s.results)
                    for (auto const& l : r.layers)
                    {
                        int32 cache = (r.fine ? 0 : 1) + (r.tall ? 2 : 0);
                        std::fwrite(&cache, 4, 1, f);
                        std::fwrite(&l.size, 4, 1, f);
                        std::fwrite(l.data, 1, std::size_t(l.size), f);
                    }

                // Version 4: the jump and drop links, each with the Detour tile it starts in.
                int32 linkCount = links;
                std::fwrite(&linkCount, 4, 1, f);
                for (std::size_t i = 0; i < s.results.size(); ++i)
                    for (auto const& k : s.results[i].links)
                    {
                        int32 const tx = (63 - tileY) * TilesPerGrid + int32(i % TilesPerGrid);
                        int32 const ty = (63 - tileX) * TilesPerGrid + int32(i / TilesPerGrid);
                        int32 const kind = k.kind;
                        std::fwrite(&tx, 4, 1, f);
                        std::fwrite(&ty, 4, 1, f);
                        std::fwrite(k.a, 4, 3, f);
                        std::fwrite(k.b, 4, 3, f);
                        std::fwrite(&kind, 4, 1, f);
                    }
                std::fclose(f);
            }
        }

        for (auto& r : s.results)
            for (auto& l : r.layers)
                dtFree(l.data);
        s.results.clear();
        s.results.shrink_to_fit();
        bool const hadGeometry = s.geo != nullptr;
        s.geo.reset();

        std::lock_guard l(printLock);
        if (!hadGeometry)
            std::printf("[%02d,%02d] no geometry\n", tileX, tileY);
        else
            std::printf("[%02d,%02d] %d tiles (%d fine), %u layers, %d object cells, %d road cells, %.1f MB, %.1fs%s%s\n", tileX, tileY, tiles, fine, count,
                objectCells, roadCells, bytes / 1048576.0, std::chrono::duration<double>(std::chrono::steady_clock::now() - s.begin).count(),
                (", " + std::to_string(links) + " links (" + std::to_string(waterLinks) + " over water, " + std::to_string(prunedLinks) + " hurry-only shortcuts, " + std::to_string(unsafeLandings) + " dropped for unsafe landings)") + (tallTiles ? (", " + std::to_string(tallTiles) + " steep tiles at 0.2 height steps") : std::string()).append(overflow ? ", " + std::to_string(overflow) + " LAYERS STILL TOO TALL" : "").append(coarsened ? ", " + std::to_string(coarsened) + " building tiles at coarse cells (too many regions)" : "").append(failed ? ", " + std::to_string(failed) + " TILES FAILED" : "").c_str(),
                times ? (" (cpu " + std::to_string(int(cpu)) + "s, slowest tile " + std::to_string(int(worst * 100) / 100.0).substr(0, 4) + "s)").c_str() : "");
        std::fflush(stdout);
    };

    std::atomic<std::size_t> cursor{ 0 };
    std::vector<std::thread> pool;
    for (unsigned w = 0; w < threads; ++w)
        pool.emplace_back([&]
        {
            for (std::size_t j; (j = cursor.fetch_add(1)) < n * PerGrid;)
            {
                std::size_t const gi = j / PerGrid;
                int const i = int(j % PerGrid);
                Slot& s = *slots[gi];
                {
                    std::unique_lock l(m);
                    cv.wait(l, [&] { return s.loaded; });
                }

                if (s.geo)
                {
                    // Detour tile coordinates: x along Recast x (WoW y), y along Recast z (WoW x), from the origin -32 grids.
                    int const baseX = (63 - grids[gi].second) * TilesPerGrid;
                    int const baseZ = (63 - grids[gi].first) * TilesPerGrid;
                    int const dx = i % TilesPerGrid, dz = i / TilesPerGrid;
                    auto b0 = std::chrono::steady_clock::now();
                    s.results[i] = BuildTile(*s.geo, dx, dz, baseX + dx, baseZ + dz);
                    if (s.results[i].overflow > 0)
                    {
                        // Too steep for 0.1 height steps: build this tile again with 0.2.
                        for (auto& l : s.results[i].layers)
                            dtFree(l.data);
                        s.results[i] = BuildTile(*s.geo, dx, dz, baseX + dx, baseZ + dz, true);
                    }

                    // A complex building can give a fine tile more regions than the layer builder can number (254): build
                    // it with coarse cells rather than leave a hole in the mesh.
                    if (s.results[i].layersFailed && s.results[i].fine)
                    {
                        bool const wasTall = s.results[i].tall;
                        s.results[i] = BuildTile(*s.geo, dx, dz, baseX + dx, baseZ + dz, wasTall, true);
                        if (s.results[i].overflow > 0 && !wasTall)
                        {
                            for (auto& l : s.results[i].layers)
                                dtFree(l.data);
                            s.results[i] = BuildTile(*s.geo, dx, dz, baseX + dx, baseZ + dz, true, true);
                        }
                    }
                    s.results[i].seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - b0).count();
                }

                if (s.remaining.fetch_sub(1) == 1)
                {
                    write(gi);
                    {
                        std::lock_guard l(m);
                        ++finished;
                    }
                    cv.notify_all();
                }
            }
        });

    for (auto& t : pool)
        t.join();
    loader.join();


    if (times)
        for (int t = 0; t < RC_MAX_TIMERS; ++t)
            if (StageMicros[t] > 1000000)
                std::printf("stage %d: %.1f cpu s\n", t, StageMicros[t] / 1e6);
    std::printf("done in %.1fs\n", std::chrono::duration<double>(std::chrono::steady_clock::now() - start).count());
    return 0;
}
