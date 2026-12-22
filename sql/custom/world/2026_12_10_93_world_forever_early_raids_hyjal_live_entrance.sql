-- Hyjal Summit (raid 2981): the way in moves to where live has it (a 10 Dec 2026 live sniff, Horde character, not in a raid group).
-- Live: gameobject 630537 "Instance Portal" on map 1, area 16853 (zone 616), at 4867.943 -3377.774 1166.115; stepping on it
-- answered SMSG_RAID_GROUP_ONLY with no client area trigger, so the portal object marks a server-side trigger. Our old way in
-- (5166 -3319.2 1641 by Thisalee Crow) was a guess about 565 yd away. The walk from the flight point (4391.5 -2835.0 1109.1)
-- reaches it on foot.

DELETE FROM `gameobject_template` WHERE `entry` = 630537;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(630537, 5, 6450, 'Instance Portal', '', '', '', 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', NULL, 71346);

DELETE FROM `gameobject` WHERE `guid` = 48181100;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181100,630537,1,616,16853,'0',0,0,0,-1,4867.943,-3377.774,1166.115,1.7419,0,0,0.7649384,0.6441035,7200,255,1,'',NULL,71346);

-- the entrance trigger sits on the portal (same 5 yd sphere as before)
UPDATE `areatrigger` SET `PosX` = 4867.943, `PosY` = -3377.774, `PosZ` = 1166.115, `Orientation` = 1.7419,
    `Comment` = 'Hyjal Summit - raid entrance (live Instance Portal 630537, Mount Hyjal)'
WHERE `SpawnId` = 48181900 AND `IsCustom` = 1;

-- outside: on the live walk-in path, 24 yd up the slope from the portal (outside the trigger), facing away from it
UPDATE `world_safe_locs` SET `LocX` = 4868.0, `LocY` = -3354.0, `LocZ` = 1182.0, `Facing` = 1.7419,
    `Comment` = 'Hyjal Summit (raid) - exit outside, up the path from the Instance Portal 630537'
WHERE `ID` = 1104150;
UPDATE `game_tele` SET `position_x` = 4868.0, `position_y` = -3354.0, `position_z` = 1182.0, `orientation` = 4.88
WHERE `id` = 2363 AND `name` = 'HyjalSummitEntrance';
