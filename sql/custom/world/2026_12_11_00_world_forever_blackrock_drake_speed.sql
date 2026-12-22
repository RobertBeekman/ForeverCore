-- Blackrock Drakes (8964, spawns 20003343 and 20003344 on Blackrock Mountain): their routes 800033430 and 800033440 have
-- MoveType Walk (0) and no Velocity, so they move at speed_walk of the template (1, about 2.5 yd/s). MoveType Run (1) and a
-- Velocity of 7 yd/s (the base flight speed of this creature) make them fly at 7 yd/s.

UPDATE `waypoint_path` SET `MoveType` = 1, `Velocity` = 7 WHERE `PathId` IN (800033430, 800033440) AND `MoveType` = 0 AND `Velocity` IS NULL;
