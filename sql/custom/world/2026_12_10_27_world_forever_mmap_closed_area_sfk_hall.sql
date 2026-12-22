-- Shadowfang Keep (bug 652, sfk652 r7): with Rethilgore's room closed (2026_12_10_25) the group walks the real way in, through the hall
-- east of the room, and that hall has the same fault: ground polygons of the terrain grid under the building's floors, joined to the real
-- floors where they come within 2x climb (the tile border y 2133.33, the corridor edge). On dev (r6 runs, 10 Dec): bots and worgs fought at
-- 76.5-77.2 under the hall floor (81.3), the tank went up and down between 80.7 and 77.2 at the tile border for 45 s (the priest waited for
-- him), and the mage stood 45 s at 73.8 under the stairs up from the corridor (floor 77.0, creature spawns at 76.98).
-- Each box closes only the polygons with every corner inside it (MMapManager::CloseAreasInTile), so a box takes the low layer and leaves
-- any polygon that reaches a real floor (picked from the r6 `.mmap polys` dump of the hall):
--   2  under the hall floor, tile [01,02]: the 77.27 slab and its slopes down to 73.8 (#3469 #3473 #3700-#3703 #3706 #3708 #3716 #3720
--      #3730 #3736); the hall's floors are 80.2 and up.
--   3  under the corridor and the stairs, x -213.4..-192: the 73.5-76.2 layer (#3661 #3662 #3677 #3679 #3681 #3682 #3684 #3694 #3699).
--      Top 76.3: the corridor's own polygons (77.0, the lowest 76.74) are not in it.
--   4  the two ramps from that layer up to 77.5 at x -192 (#3697 #3698), a box that holds nothing else of the listing.
--   5  under the corridor west of x -213.2 down to 70 (#3445 #3446 #3449 #3450 #3452-#3454 #3456); top 76.6, so the corridor (77.0) and
--      the slope #3447 that is part of its edge stay open.
--   6  north of the tile border: the 77.16-77.43 grid (#1700 #2009 #2060) under the floors at 79.8-81.2 (creature spawns at 79.8-79.85).
-- Additive, no mmap change. Safe to run again.
DELETE FROM `mmap_closed_area` WHERE `id` BETWEEN 2 AND 6;
INSERT INTO `mmap_closed_area` (`id`,`map`,`min_x`,`max_x`,`min_y`,`max_y`,`min_z`,`max_z`,`comment`) VALUES
(2,33,-217.2,-191.9,2111.9,2133.4,73.5,77.6,'Shadowfang Keep: the grid under the hall east of Rethilgore''s room (bug 652)'),
(3,33,-213.4,-191.9,2091,2112.1,73.4,76.3,'Shadowfang Keep: the low layer under the corridor and the stairs up to the hall (bug 652)'),
(4,33,-200.4,-191.9,2100.7,2112.1,73.7,77.6,'Shadowfang Keep: the ramps from that low layer up to x -192 (bug 652)'),
(5,33,-223.6,-213.2,2094,2112.1,70,76.6,'Shadowfang Keep: the low layer under the corridor west of the stairs (bug 652)'),
(6,33,-234.8,-191.9,2133.2,2176.1,77.1,77.5,'Shadowfang Keep: the grid under the halls north of the tile border (bug 652)');
