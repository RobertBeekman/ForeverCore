-- Shadowfang Keep (bug 652, sfk652 r9): the terrain grid goes on east of x -192, past the boxes of 2026_12_10_27. In the r8 runs on dev
-- (10 Dec, run 2) the hunter, the tank and the rogue walked out along x -192.0, y 2157-2176 at 77.2: on the open polygons just east of
-- box 6, under the halls (floors 79.8 and up).
--   7  tile [02,02], the 77.43-78.49 grid east of box 6 (#2270 #2271 #2272 #2273 #2298 #2299, all "no model" in the r7 `.mmap polys`
--      dump). Top 78.6: #2292 at (-178, 2135) starts at 79.0 and the floors at the east end of the hall (#2274 #2275, 81.7-84.4) stay
--      open. East end -170.6, the last corner of the listing (#2299); what lies north of y 2176 and further east is not in the dump yet.
-- Each box closes only the polygons with every corner inside it (MMapManager::CloseAreasInTile). Additive, no mmap change. Safe to run
-- again.
DELETE FROM `mmap_closed_area` WHERE `id` = 7;
INSERT INTO `mmap_closed_area` (`id`,`map`,`min_x`,`max_x`,`min_y`,`max_y`,`min_z`,`max_z`,`comment`) VALUES
(7,33,-192.1,-170.6,2133.2,2176.1,77.3,78.6,'Shadowfang Keep: the grid east of the halls north of the tile border (bug 652)');
