-- An Epic Ride 99217: the three kodos to inspect are level 1-2, as on live.
-- 2026_12_11_67_world_forever_epic_ride_kodo_level.sql (2026-12-11).
--
-- 2026_12_11_60 made templates for Great Brown Kodo 276876, Great Gray Kodo 276877 and Great White Kodo 276879 and copied
-- their level from Swift Gray Wolf 276805 (10). The live NPC check shows them at level 1-2.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

UPDATE `creature_classic_level` SET `level_min` = 1, `level_max` = 2 WHERE `entry` IN (276876, 276877, 276879);
