-- Good Steel (91732, Jasperlode Mine): four of the nine Mining Tools (562114) floated over the mine floor or sat under it, still
-- clickable (Discord, lostintherealm 2026-12-10). The spawns came with guessed heights in 2026_11_05_99 (one at 107.8, on the hill
-- over the mine). Their x and y match where players find them on live (EG Link). New heights = the standing surface under each spawn
-- inside the mine (.playerbot groundz on dev, 2026-12-10). The other five already stand on the floor.
UPDATE `gameobject` SET `position_z` = 58.02 WHERE `guid` = 56211400 AND `id` = 562114;  -- was 60.83 (2.8 yd over the floor)
UPDATE `gameobject` SET `position_z` = 57.68 WHERE `guid` = 56211402 AND `id` = 562114;  -- was 107.758 (on the hill over the mine)
UPDATE `gameobject` SET `position_z` = 63.06 WHERE `guid` = 56211406 AND `id` = 562114;  -- was 59.2 (3.9 yd under the entrance floor)
UPDATE `gameobject` SET `position_z` = 63.32 WHERE `guid` = 56211407 AND `id` = 562114;  -- was 60.988 (2.3 yd under the entrance floor)
