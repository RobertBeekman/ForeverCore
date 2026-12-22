-- Chakuyak (268558, Mulgore, the quest beast of its Forever quest): seven of him stood at once (Discord bug-report,
-- MalformedPacket 2026-12-10 "Chakuyak and Urs'anah Bugs"). 2026_11_05_99 restored his spawns from the Wowhead map pins:
-- seven spots on a grid (26855800-26855806), one creature each. A named quest beast is one creature; the pins are the
-- places he has been seen. Now one pool over the seven spots, one alive at a time (as Calefactus 48173000 and the other
-- named rares). Pool entry = his first guid. (Urs'anah 251115 already lost his second copy in 2026_11_26_70.)
-- Safe to run again.
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` BETWEEN 26855800 AND 26855806;
DELETE FROM `pool_template` WHERE `entry` = 26855800;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES (26855800, 1, 'Chakuyak (Mulgore): one of his seven spots');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 0, `guid`, 26855800, 0, 'Chakuyak' FROM `creature` WHERE `guid` BETWEEN 26855800 AND 26855806 AND `id` = 268558;
