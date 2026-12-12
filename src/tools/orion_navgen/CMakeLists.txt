# Orion: builds Orion's own player navigation mesh from the extracted maps and vmaps (see orion_navgen.cpp).

set(TILECACHE ${CMAKE_SOURCE_DIR}/dep/recastnavigation/DetourTileCache)

add_executable(orion_navgen
  orion_navgen.cpp
  OrionLayers.cpp
  ${TILECACHE}/Source/DetourTileCacheBuilder.cpp)

target_include_directories(orion_navgen
  PRIVATE
    ${TILECACHE}/Include)

target_link_libraries(orion_navgen
  PRIVATE
    trinity-core-interface
    extractor_common
    mmaps_common
    zlib)

set_target_properties(orion_navgen
  PROPERTIES
    FOLDER "tools")
