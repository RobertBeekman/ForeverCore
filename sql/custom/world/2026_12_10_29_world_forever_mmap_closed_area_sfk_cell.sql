-- Shadowfang Keep (bug 652, sfk652 r10): the terrain grid under Deathstalker Adamant's cell and the south end of Rethilgore's room,
-- west of the corridor's end. Row 1 (2026_12_10_25) starts at y 2116, so these polygons reach past it and stayed open; in the r8 led
-- runs the hunter's step back went over them into the cell (4 y as the crow flies) and the tank died chasing Adamant.
-- Picked from the r9 `.mmap polys 10 6 corners` dump at (-238.0, 2113.0) (cell floor 81.3-82.1, #3150 #3195 #3197 #3198):
--   8  #3152 (74.87-77.27, no model, the cell floor 4.8 y over it). East edge -235.1: #3151 (-234.7, 76.74-77.0, no model over it),
--      the corridor's own end, stays open.
--   9  #3162 #3163 #3461 (77.0-77.27, no model, the floors 4.0-4.6 y over them). South edge y 2111.9: #3151 stays open; top 77.3:
--      the corridor (#3435 #3436 #3442, 77.0-78.9, model) and the ramp up to the room (#3477, 77.27-80.2) stay open.
-- Each box closes only the polygons with every corner inside it (MMapManager::CloseAreasInTile). Additive, no mmap change. Safe to run
-- again.
DELETE FROM `mmap_closed_area` WHERE `id` IN (8, 9);
INSERT INTO `mmap_closed_area` (`id`,`map`,`min_x`,`max_x`,`min_y`,`max_y`,`min_z`,`max_z`,`comment`) VALUES
(8,33,-254.2,-235.1,2108.7,2112.1,74.8,77.3,'Shadowfang Keep: the grid under Deathstalker Adamant''s cell (bug 652)'),
(9,33,-254.2,-231.6,2111.9,2133.4,76.9,77.3,'Shadowfang Keep: the grid under the cells and the south end of Rethilgore''s room (bug 652)');
