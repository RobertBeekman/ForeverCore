# Orion: dumps item knowledge (name, quality, prices, stack size, class) from the client's Item.db2 and ItemSparse.db2.

add_executable(item_db2_dump
  item_db2_dump.cpp)

target_include_directories(item_db2_dump
  PRIVATE
    ${CMAKE_SOURCE_DIR}/src/server/game/DataStores
    ${CMAKE_SOURCE_DIR}/src/server/game/Miscellaneous)

target_link_libraries(item_db2_dump
  PRIVATE
    trinity-core-interface
    shared)

set_target_properties(item_db2_dump
  PROPERTIES
    FOLDER "tools")
