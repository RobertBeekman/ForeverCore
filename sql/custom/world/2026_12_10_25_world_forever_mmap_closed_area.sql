-- Navmesh boxes no one walks (MMAP::NavClosedArea): when a tile loads, every ground polygon whose corners all lie in a box of its map
-- is closed (no path, no nearest-polygon answer). The mmap files stay as they are.
CREATE TABLE IF NOT EXISTS `mmap_closed_area` (
  `id` int unsigned NOT NULL,
  `map` int unsigned NOT NULL,
  `min_x` float NOT NULL,
  `max_x` float NOT NULL,
  `min_y` float NOT NULL,
  `max_y` float NOT NULL,
  `min_z` float NOT NULL,
  `max_z` float NOT NULL,
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Shadowfang Keep (bug 652): Rethilgore's room floor is a model at z 81.18 over the terrain grid at 77.21. The mesh generator built a
-- walkable layer on the grid under the room and joined it to the floor through gaps in the floor model; units walked down and fought
-- there (the tank and Rethilgore at 77.2-77.8, sfk652 r4). The joins are Detour's links across the tile border at y 2133.33 (it links
-- edges within twice the climb height, and the two floors are about 4 y apart); the room to the east has the same. The box is the grid
-- layer under both rooms (x -258..-213, y 2116..2155) at the grid's height only (z 76.5..77.6): the floors at 81.1+ and the corridor at
-- 76.9 south of the rooms (y 2111-2112, the patrol node -228,2112.3) are outside it. A polygon only partly in the box stays open.
DELETE FROM `mmap_closed_area` WHERE `id`=1;
INSERT INTO `mmap_closed_area` (`id`,`map`,`min_x`,`max_x`,`min_y`,`max_y`,`min_z`,`max_z`,`comment`) VALUES
(1,33,-258,-213,2116,2155,76.5,77.6,'Shadowfang Keep: the grid under Rethilgore''s room floor and the room east of it (bug 652)');
