-- Wetlands: the Menethil lake cluster of Giant Wetlands Crocolisks (2089) for quest 471 "Apprentice's Duties".
-- Contributed by Zapgun (ForeverCore PR #542), taken with credit.
--
-- Our world data has only the 13 northern Sundown Marsh/Saltspray Glen spawns of 2089. Live Forever has a second
-- cluster in the lake east/southeast of Menethil Harbour: the EG Link live data (1.60.1 build 71139) saw Giant
-- Wetlands Crocolisks at -3751.2 -1098 and -3742.7 -1094, next to row +1 below. Wowhead quest 471 comments
-- describe the same lake ("at the South end at 16,58").
-- X/Y are Questie Classic Era NPC pins converted to world coordinates; Z is the terrain height at each point
-- (underwater, as expected). Orientation 0 and the depth in the water are inferred; other fields copy the
-- existing 2089 rows. VerifiedBuild 0: reconstructed positions, not a capture.
-- Guids 48180000-48180005 (block 48180000-48180009). Safe to run again.

SET @CGUID := 48180000;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+5;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(@CGUID+0, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3793.85, -1085.07, -28.03, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0),
(@CGUID+1, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3740.88, -1107.38, -42.82, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0),
(@CGUID+2, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3815.65, -1164.80, -14.07, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0),
(@CGUID+3, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3780.61, -1145.80, -29.16, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0),
(@CGUID+4, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3821.16, -1121.42, -12.40, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0),
(@CGUID+5, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3845.72, -1077.22,  -5.27, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, 0);

-- The outdoor-combat spawn group the other open-world creatures use (2026_11_16_67 only picks up spawns that existed then).
DELETE FROM `spawn_group` WHERE `groupId` = 901036 AND `spawnType` = 0 AND `spawnId` BETWEEN @CGUID+0 AND @CGUID+5;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(901036, 0, @CGUID+0),
(901036, 0, @CGUID+1),
(901036, 0, @CGUID+2),
(901036, 0, @CGUID+3),
(901036, 0, @CGUID+4),
(901036, 0, @CGUID+5);
