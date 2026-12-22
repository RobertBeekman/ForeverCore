-- WoW Forever live realm: fixes from Karrz's live captures of 4 December 2026 18:22, 5 December 16:10 and 5 December 22:46
-- (clients 1.60.1.71139 and 71309). Only what live showed and our world lacks or has differently. Safe to run again.

-- 1. Mokvar (Orgrimmar). Live has one Mokvar, entry 230317, standing where our classic Mokvar 16012 stands. We had both: 16012 at
--    that spot and a 230317 about 30 yards away (2026_11_20_93). Live's 230317 offers A Supernatural Device 8923, which ours gave
--    from 16012. The 16012 spawn goes, the 230317 spawn moves to live's spot, and every quest 16012 gave or took moves to 230317 so
--    no part of the chain is lost. (The 16012 template stays; nothing else uses it.)
DELETE FROM `creature` WHERE `guid` = 20302423 AND `id` = 16012;
UPDATE `creature` SET `position_x` = 1915.690, `position_y` = -4170.669, `position_z` = 41.225, `orientation` = 0.7505, `zoneId` = 1637, `areaId` = 1637
WHERE `guid` = 47600404 AND `id` = 230317;
INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) SELECT 230317, `quest`, 71139 FROM `creature_queststarter` WHERE `id` = 16012;
INSERT IGNORE INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) SELECT 230317, `quest`, 71139 FROM `creature_questender` WHERE `id` = 16012;
DELETE FROM `creature_queststarter` WHERE `id` = 16012;
DELETE FROM `creature_questender` WHERE `id` = 16012;
-- Live's gossip menu 7070 has the vendor option (230317 already has the vendor list and the vendor flag).
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 7070 AND `OptionID` = 0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(7070,123617,0,1,'Mistakes were made. Maybe you could sell me replacements?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);

-- 2. Meeting Stone 700633 at Alcaz Island (Dustwallow Marsh): live has it, we had neither the object nor the spawn.
DELETE FROM `gameobject_template` WHERE `entry` = 700633;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(700633,23,5492,'Meeting Stone','','','',1,1,60,16620,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7420,10,'','',NULL,71139);
DELETE FROM `gameobject` WHERE `guid` = 48179000;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48179000,700633,1,15,2079,'0',0,0,0,-1,-2542.574,-4892.719,33.692,3.3161,0,0,-0.9961939,0.0871650,120,255,1,'',NULL,71139);

-- 3. Creature factions live sends (FactionTemplate in the create packets; each kind seen with one value only, standing in the world,
--    not summoned, charmed or created by anyone). The Theramore guards are left out on purpose: live showed them with different
--    factions on 3 and 4 December.
-- 4 December 18:22 (Night Elf hunter)
UPDATE `creature_template` SET `faction`=123  WHERE `entry`=2615;              -- Air Force Alarm Bot (Horde), ours 125
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=257296;            -- Muggol Breezebeard, ours 29
UPDATE `creature_template` SET `faction`=3674 WHERE `entry`=266847;            -- Anastasia Miller, ours 35
UPDATE `creature_template` SET `faction`=474  WHERE `entry`=267525;            -- Wizzik Dustfizz, ours 1605 (also seen 5 Dec 22:46)
UPDATE `creature_template` SET `faction`=150  WHERE `entry` IN (268622,268623); -- Encroaching Soldier, Outraged Pillager, ours 122
UPDATE `creature_template` SET `faction`=35   WHERE `entry` IN (270542,270543,270544); -- Brown Horse, Chestnut Mare, Pinto, ours 15
UPDATE `creature_template` SET `faction`=14   WHERE `entry`=272291;            -- Lost Knight, ours 21
UPDATE `creature_template` SET `faction`=80   WHERE `entry`=276318;            -- Idrieth Mossgrove, ours 12
-- 4 December 18:22 and 5 December 22:46
UPDATE `creature_template` SET `faction`=35   WHERE `entry` IN (223212,267963); -- [DNT] Tanaris - Arena Stalker, Quadcopter, ours 16
-- 5 December 22:46 (Undead rogue)
UPDATE `creature_template` SET `faction`=876  WHERE `entry`=10540;             -- Vol'jin, ours 125
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=217683;            -- Altar of the Wind Spirit, ours 16
UPDATE `creature_template` SET `faction`=1074 WHERE `entry` IN (260383,264663); -- Sergeant Ulka (ours 85), Dead Orc (ours 35)
UPDATE `creature_template` SET `faction`=22   WHERE `entry` IN (266849,266850); -- Ridgeshade Lurker, Ridgeshade Creeper, ours 14
UPDATE `creature_template` SET `faction`=85   WHERE `entry`=274974;            -- Enraged Orgrimmar Grunt, ours 7
UPDATE `creature_template` SET `faction`=74   WHERE `entry` IN (275662,275663); -- Spitelash Scout, Spitelash Attendant, ours 14
UPDATE `creature_template` SET `faction`=514  WHERE `entry`=276194;            -- Dustwind Eggtender, ours 14
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=277864;            -- "Reliable" Mike, ours 29
