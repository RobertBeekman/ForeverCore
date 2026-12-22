-- Spawns that stood under the ground, found by checking every pin-import and estimated spawn
-- against the server's own terrain and vmap heights. Each moves only up or down onto the
-- ground at the same spot (the walkable top surface where a rock sits on the terrain).
-- Every change is guarded by guid, entry and the old height, so it is safe to run twice.

-- Bristleback camp above Palemane Rock (Everlake import put them 130 yd down, at the
-- Palemane gnolls' height below the cliff). Live sees them on top.
UPDATE `creature` SET `position_z`=183.84 WHERE `guid`=920004572 AND `id`=253524 AND `position_z` BETWEEN 45.7 AND 45.9;
UPDATE `creature` SET `position_z`=172.57 WHERE `guid`=920004569 AND `id`=253524 AND `position_z` BETWEEN 40.9 AND 41.1;
UPDATE `creature` SET `position_z`=175.15 WHERE `guid`=920004654 AND `id`=253526 AND `position_z` BETWEEN 40.9 AND 41.1;
UPDATE `creature` SET `position_z`=175.67 WHERE `guid`=920001021 AND `id`=252711 AND `position_z` BETWEEN 40.9 AND 41.1;

-- Wild Gryphon (guid 191507): 25 yd under the hill, the other gryphons nearby stand on it.
UPDATE `creature` SET `position_z`=93.33 WHERE `guid`=191507 AND `id`=2347 AND `position_z` BETWEEN 68.3 AND 68.4;

-- Outcast Necrokhan (map pin import): 23 yd under the ground.
UPDATE `creature` SET `position_z`=135.03 WHERE `guid`=920095107 AND `id`=253275 AND `position_z` BETWEEN 111.4 AND 111.6;

-- Orgrul, Magram quest giver: two estimated spots 14 yd apart, both 20 yd under the ground.
-- He is one NPC: keep 47222000 on the ground, drop the second copy (no addon, group, pool,
-- formation or script uses it).
UPDATE `creature` SET `position_z`=87.16 WHERE `guid`=47222000 AND `id`=253136 AND `position_z` BETWEEN 66.4 AND 66.5;
DELETE FROM `creature_addon` WHERE `guid`=47222001;
DELETE FROM `creature` WHERE `guid`=47222001 AND `id`=253136;
