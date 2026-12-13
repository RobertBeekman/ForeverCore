// Orion: writes one TSV line per item from the client's own DB2 files:
// id, name, quality, sell price (copper), buy price, max stack, bag slots, class, subclass, bonding, start quest, item level,
// required level. Usage: item_db2_dump <dbc/enUS dir> <out.tsv>

#include "DB2FileSystemSource.h"
#include "DB2LoadInfo.h"
#include "DB2Structure.h"
#include <cstdio>
#include <exception>
#include <string>
#include <unordered_map>
#include <vector>

// Calls f(id, record) for every record and every copy of one, under the copy's id.
template <typename F>
static void ForEachRecord(std::string const& path, DB2LoadInfo const* info, F f)
{
    DB2FileSystemSource source(path);
    DB2FileLoader loader;
    loader.Load(&source, info);
    std::unordered_map<uint32, uint32> index; // id -> record number
    for (uint32 i = 0; i < loader.GetRecordCount(); ++i)
        if (DB2Record r = loader.GetRecord(i))
        {
            index[r.GetId()] = i;
            f(r.GetId(), r);
        }
    for (uint32 i = 0; i < loader.GetRecordCopyCount(); ++i)
    {
        DB2RecordCopy copy = loader.GetRecordCopy(i);
        auto from = index.find(copy.SourceRowId);
        if (from != index.end())
            f(copy.NewRowId, loader.GetRecord(from->second));
    }
}

// "models" mode: <out> gets one line per creature display: display id, model id, display scale, collision height, collision
// width, model scale, mount height; <out>.races gets race, sex, display id for every playable race model. The server works out
// a unit's collision height from these (Unit::GetCollisionHeight).
static int DumpModels(std::string const& dir, char const* outPath)
{
    try
    {
        struct Model { float height, width, scale, mount; };
        std::unordered_map<uint32, Model> models;
        ForEachRecord(dir + "/CreatureModelData.db2", &CreatureModelDataLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            models[id] = { r.GetFloat("CollisionHeight"), r.GetFloat("CollisionWidth"), r.GetFloat("ModelScale"), r.GetFloat("MountHeight") };
        });

        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        ForEachRecord(dir + "/CreatureDisplayInfo.db2", &CreatureDisplayInfoLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            uint32 modelId = r.GetUInt16("ModelID");
            auto m = models.find(modelId);
            if (m == models.end())
                return;
            std::fprintf(out, "%u\t%u\t%.4f\t%.4f\t%.4f\t%.4f\t%.4f\n", id, modelId, r.GetFloat("CreatureModelScale"), m->second.height,
                m->second.width, m->second.scale, m->second.mount);
            ++n;
        });
        std::fclose(out);

        std::unordered_map<uint32, std::pair<int, uint32>> chrModels; // chr model id -> sex, display id
        ForEachRecord(dir + "/ChrModel.db2", &ChrModelLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            chrModels[id] = { int(int8(r.GetUInt8("Sex"))), r.GetUInt32("DisplayID") };
        });
        FILE* races = std::fopen((std::string(outPath) + ".races").c_str(), "w");
        if (!races)
            return 2;
        ForEachRecord(dir + "/ChrRaceXChrModel.db2", &ChrRaceXChrModelLoadInfo::Instance, [&](uint32, DB2Record const& r)
        {
            auto c = chrModels.find(uint32(r.GetInt32("ChrModelID")));
            if (c != chrModels.end())
                std::fprintf(races, "%u\t%d\t%u\n", unsigned(r.GetUInt8("ChrRacesID")), c->second.first, c->second.second);
        });
        std::fclose(races);
        std::printf("%zu models, %u displays\n", models.size(), n);
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error: %s\n", e.what());
        return 3;
    }
    return 0;
}

// "locks" mode: <out> gets one line per lock: id, then type:index:skill for each used slot. Type 1 is an item (index = item id),
// type 2 a lock type such as lockpicking or opening (index = LockType id, skill = required skill). This is how a door or chest
// says what opens it.
static int DumpLocks(std::string const& dir, char const* outPath)
{
    try
    {
        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        ForEachRecord(dir + "/Lock.db2", &LockLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            std::fprintf(out, "%u", id);
            for (int k = 1; k <= 8; ++k)
            {
                std::string s = std::to_string(k);
                uint8 type = r.GetUInt8(("Type" + s).c_str());
                if (type)
                    std::fprintf(out, "\t%u:%d:%u", unsigned(type), r.GetInt32(("Index" + s).c_str()), unsigned(r.GetUInt16(("Skill" + s).c_str())));
            }
            std::fprintf(out, "\n");
            ++n;
        });
        std::fclose(out);
        std::printf("%u locks\n", n);
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error: %s\n", e.what());
        return 3;
    }
    return 0;
}

// "factions" mode: <out> gets one line per faction template: id, faction, flags, faction group, friend group, enemy group, then
// the 8 enemy factions and the 8 friend factions. <out>.factions gets one line per faction with a reputation: id, reputation
// index, then for each of its 4 starting-reputation slots: race mask (64 bits), class mask, base reputation, reputation flags.
// Together they say how a creature's faction reacts to a player, the way the server works it out.
static int DumpFactions(std::string const& dir, char const* outPath)
{
    try
    {
        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        ForEachRecord(dir + "/FactionTemplate.db2", &FactionTemplateLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            std::fprintf(out, "%u\t%u\t%d\t%u\t%u\t%u", id, unsigned(r.GetUInt16("Faction")), r.GetInt32("Flags"),
                unsigned(r.GetUInt8("FactionGroup")), unsigned(r.GetUInt8("FriendGroup")), unsigned(r.GetUInt8("EnemyGroup")));
            for (int k = 1; k <= 8; ++k)
                std::fprintf(out, "\t%u", unsigned(r.GetUInt16(("Enemies" + std::to_string(k)).c_str())));
            for (int k = 1; k <= 8; ++k)
                std::fprintf(out, "\t%u", unsigned(r.GetUInt16(("Friend" + std::to_string(k)).c_str())));
            std::fprintf(out, "\n");
            ++n;
        });
        std::fclose(out);

        FILE* fout = std::fopen((std::string(outPath) + ".factions").c_str(), "w");
        if (!fout)
            return 2;
        uint32 m = 0;
        ForEachRecord(dir + "/Faction.db2", &FactionLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            int16 index = int16(r.GetUInt16("ReputationIndex"));
            if (index < 0)
                return;
            std::fprintf(fout, "%u\t%d", id, int(index));
            for (int k = 1; k <= 4; ++k)
            {
                std::string s = std::to_string(k);
                uint64 race = uint64(uint32(r.GetInt32(("ReputationRaceMask" + s + "1").c_str())))
                    | uint64(uint32(r.GetInt32(("ReputationRaceMask" + s + "2").c_str()))) << 32;
                std::fprintf(fout, "\t%llu:%d:%d:%u", static_cast<unsigned long long>(race), int(int16(r.GetUInt16(("ReputationClassMask" + s).c_str()))),
                    r.GetInt32(("ReputationBase" + s).c_str()), unsigned(r.GetUInt16(("ReputationFlags" + s).c_str())));
            }
            std::fprintf(fout, "\n");
            ++m;
        });
        std::fclose(fout);
        std::printf("%u faction templates, %u factions with reputation\n", n, m);
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error: %s\n", e.what());
        return 3;
    }
    return 0;
}

// casts: spell, base cast time (ms), movement bits, for every spell with a cast time or a channel (SpellMisc, SpellCastTimes,
// SpellInterrupts; difficulty 0 rows). Bits, following the server's Spell::CheckMovement: 1 the cast stops if we move (cast time
// and the Movement interrupt flag), 2 channeled, 4 the channel stops if we move or turn. SpellID is a parent field (kept outside
// the record), so these tables are read whole the way the server does, into its own structs.
template <typename T>
static std::vector<T const*> LoadWhole(std::string const& path, DB2LoadInfo const* info)
{
    auto* source = new DB2FileSystemSource(path);
    auto* loader = new DB2FileLoader(); // kept alive: the rows point into its data
    loader->Load(source, info);
    uint32 size = 0;
    char** index = nullptr;
    char* data = loader->AutoProduceData(size, index);
    loader->AutoProduceRecordCopies(size, index, data);
    std::vector<T const*> rows;
    for (uint32 i = 0; i < size; ++i)
        if (index[i])
            rows.push_back(reinterpret_cast<T const*>(index[i]));
    return rows;
}

static int DumpCasts(std::string const& dir, char const* outPath)
{
    try
    {
        std::unordered_map<uint32, int32> castTimes;
        for (auto const* r : LoadWhole<SpellCastTimesEntry>(dir + "/SpellCastTimes.db2", &SpellCastTimesLoadInfo::Instance))
            castTimes[r->ID] = r->Base;
        std::unordered_map<uint32, SpellInterruptsEntry const*> interrupts;
        for (auto const* r : LoadWhole<SpellInterruptsEntry>(dir + "/SpellInterrupts.db2", &SpellInterruptsLoadInfo::Instance))
            if (r->DifficultyID == 0)
                interrupts[r->SpellID] = r;

        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        for (auto const* r : LoadWhole<SpellMiscEntry>(dir + "/SpellMisc.db2", &SpellMiscLoadInfo::Instance))
        {
            if (r->DifficultyID != 0)
                continue;
            auto ct = castTimes.find(r->CastingTimeIndex);
            int32 castMs = ct == castTimes.end() ? 0 : ct->second;
            bool channeled = (r->Attributes[1] & (0x4 | 0x40)) != 0; // SPELL_ATTR1_IS_CHANNELLED / IS_SELF_CHANNELLED
            auto in = interrupts.find(r->SpellID);
            uint32 bits = 0;
            if (castMs > 0 && in != interrupts.end() && (in->second->InterruptFlags & 0x1)) // SpellInterruptFlags::Movement
                bits |= 1;
            if (channeled)
            {
                bits |= 2;
                if (in != interrupts.end() && (in->second->ChannelInterruptFlags[0] & (0x8 | 0x10))) // Moving | Turning
                    bits |= 4;
            }
            if (castMs <= 0 && !channeled)
                continue;
            std::fprintf(out, "%u\t%d\t%u\n", r->SpellID, castMs, bits);
            ++n;
        }
        std::fclose(out);
        std::printf("%u spells with a cast time or channel\n", n);
        return 0;
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "%s\n", e.what());
        return 1;
    }
}

// mounts: mount id, the spell that summons it, mount type (Mount.db2), for Orion's action bar (a mount button holds the mount id).
static int DumpMounts(std::string const& dir, char const* outPath)
{
    try
    {
        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        ForEachRecord(dir + "/Mount.db2", &MountLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            std::fprintf(out, "%u\t%d\t%u\n", id, r.GetInt32("SourceSpellID"), unsigned(r.GetUInt16("MountTypeID")));
            ++n;
        });
        std::fclose(out);
        std::printf("%u mounts\n", n);
        return 0;
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "%s\n", e.what());
        return 1;
    }
}

// "equipfx" mode: one line per wearable item: id, name, required level, inventory type, quality, then its stat types
// (s:<type>) and, for each item effect, t<trigger>:<spell>:<effect>/<aura>/<misc>/<points> per spell effect. Used once to pick
// test items covering every kind of stat line; the bot doesn't read it.
static int DumpEquipEffects(std::string const& dir, char const* outPath)
{
    try
    {
        std::unordered_map<uint32, std::vector<std::string>> spellEffects;
        // The parent fields (an effect's spell, a link's item) aren't in the record data: load these whole, as the server does.
        for (auto const* r : LoadWhole<SpellEffectEntry>(dir + "/SpellEffect.db2", &SpellEffectLoadInfo::Instance))
        {
            char buf[96];
            std::snprintf(buf, sizeof(buf), "%d/%d/%d/%.0f", int(r->Effect), int(r->EffectAura), int(r->EffectMiscValue[0]), r->EffectBasePoints);
            spellEffects[uint32(r->SpellID)].push_back(buf);
        }
        std::unordered_map<uint32, std::pair<int, int32>> effects; // item effect id -> trigger, spell
        for (auto const* r : LoadWhole<ItemEffectEntry>(dir + "/ItemEffect.db2", &ItemEffectLoadInfo::Instance))
            effects[r->ID] = { int(r->TriggerType), r->SpellID };
        std::unordered_map<uint32, std::vector<uint32>> itemEffects;
        for (auto const* r : LoadWhole<ItemXItemEffectEntry>(dir + "/ItemXItemEffect.db2", &ItemXItemEffectLoadInfo::Instance))
            itemEffects[r->ItemID].push_back(uint32(r->ItemEffectID));

        FILE* out = std::fopen(outPath, "w");
        if (!out)
            return 2;
        uint32 n = 0;
        ForEachRecord(dir + "/ItemSparse.db2", &ItemSparseLoadInfo::Instance, [&](uint32 id, DB2Record const& r)
        {
            int inv = int(int8(r.GetUInt8("InventoryType")));
            if (inv <= 0 || inv == 18 || inv == 24 || inv == 27) // not worn, bags, ammo, quiver
                return;
            std::fprintf(out, "%u\t%s\t%d\t%d\t%d\t", id, r.GetString("Display"), int(int8(r.GetUInt8("RequiredLevel"))), inv,
                int(int8(r.GetUInt8("OverallQualityID"))));
            for (int k = 1; k <= 10; ++k)
            {
                int32 stat = r.GetInt32(("StatModifierBonusStat" + std::to_string(k)).c_str());
                if (stat >= 0)
                    std::fprintf(out, "s:%d ", stat);
            }
            for (uint32 e : itemEffects[id])
            {
                auto f = effects.find(e);
                if (f == effects.end())
                    continue;
                for (std::string const& s : spellEffects[uint32(f->second.second)])
                    std::fprintf(out, "t%d:%d:%s ", f->second.first, f->second.second, s.c_str());
            }
            std::fprintf(out, "\n");
            ++n;
        });
        std::fclose(out);
        std::printf("%u wearable items\n", n);
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error: %s\n", e.what());
        return 3;
    }
    return 0;
}

int main(int argc, char** argv)
{
    if (argc < 3)
    {
        std::fprintf(stderr, "usage: item_db2_dump <dbc dir> <out.tsv>\n");
        return 1;
    }

    std::string dir = argv[1];
    if (argc >= 4 && std::string(argv[3]) == "models")
        return DumpModels(dir, argv[2]);
    if (argc >= 4 && std::string(argv[3]) == "factions")
        return DumpFactions(dir, argv[2]);
    if (argc >= 4 && std::string(argv[3]) == "locks")
        return DumpLocks(dir, argv[2]);
    if (argc >= 4 && std::string(argv[3]) == "casts")
        return DumpCasts(dir, argv[2]);
    if (argc >= 4 && std::string(argv[3]) == "mounts")
        return DumpMounts(dir, argv[2]);
    if (argc >= 4 && std::string(argv[3]) == "equipfx")
        return DumpEquipEffects(dir, argv[2]);

    try
    {
        std::unordered_map<uint32, std::pair<int32, uint32>> classes; // id -> class, subclass
        {
            DB2FileSystemSource source(dir + "/Item.db2");
            DB2FileLoader loader;
            loader.Load(&source, &ItemLoadInfo::Instance);
            for (uint32 i = 0; i < loader.GetRecordCount(); ++i)
            {
                DB2Record r = loader.GetRecord(i);
                if (!r)
                    continue;
                classes[r.GetId()] = { r.GetInt32("ClassID"), r.GetUInt8("SubclassID") };
            }
            for (uint32 i = 0; i < loader.GetRecordCopyCount(); ++i)
            {
                DB2RecordCopy copy = loader.GetRecordCopy(i);
                auto from = classes.find(copy.SourceRowId);
                if (from != classes.end())
                    classes[copy.NewRowId] = from->second;
            }
            std::printf("Item.db2: %u records, %u copies, %zu ids\n", loader.GetRecordCount(), loader.GetRecordCopyCount(), classes.size());
        }

        DB2FileSystemSource source(dir + "/ItemSparse.db2");
        DB2FileLoader loader;
        loader.Load(&source, &ItemSparseLoadInfo::Instance);
        FILE* out = std::fopen(argv[2], "w");
        if (!out)
            return 2;

        // Copies share a source row's fields under a new id.
        std::unordered_multimap<uint32, uint32> copies; // source row id -> new id
        for (uint32 i = 0; i < loader.GetRecordCopyCount(); ++i)
        {
            DB2RecordCopy copy = loader.GetRecordCopy(i);
            copies.emplace(copy.SourceRowId, copy.NewRowId);
        }
        std::printf("ItemSparse.db2: %u records, %u copies\n", loader.GetRecordCount(), loader.GetRecordCopyCount());

        uint32 n = 0;
        for (uint32 i = 0; i < loader.GetRecordCount(); ++i)
        {
            DB2Record r = loader.GetRecord(i);
            if (!r)
                continue;
            std::vector<uint32> ids{ r.GetId() };
            auto range = copies.equal_range(r.GetId());
            for (auto it = range.first; it != range.second; ++it)
                ids.push_back(it->second);
            for (uint32 id : ids)
            {
            auto c = classes.find(id);
            std::fprintf(out, "%u\t%s\t%d\t%u\t%u\t%d\t%u\t%d\t%u\t%u\t%d\t%u\t%d\n", id, r.GetString("Display"),
                int(int8(r.GetUInt8("OverallQualityID"))), r.GetUInt32("SellPrice"), r.GetUInt32("BuyPrice"), r.GetInt32("Stackable"),
                unsigned(r.GetUInt8("ContainerSlots")), c != classes.end() ? c->second.first : -1,
                c != classes.end() ? c->second.second : 0u, unsigned(r.GetUInt8("Bonding")), r.GetInt32("StartQuestID"),
                unsigned(r.GetUInt16("ItemLevel")), int(int8(r.GetUInt8("RequiredLevel"))));
            ++n;
            }
        }
        std::fclose(out);
        std::printf("%u items\n", n);
    }
    catch (std::exception const& e)
    {
        std::fprintf(stderr, "error: %s\n", e.what());
        return 3;
    }
    return 0;
}
