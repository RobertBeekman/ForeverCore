-- WoW Forever live realm: fixes from Karrz's live capture of 5 December 2026 19:55 (client 1.60.1.71309, ruRU, Night Elf hunter:
-- Riverglades, Stormwind, Redridge, Krol'dok Stronghold, Hillsbrad, Desolace, Feralas, Stranglethorn). English texts come from
-- Karrz's live client cache of 5 December 2026 (enUS). Only what live showed and our world lacks or has differently.
-- Safe to run again.

-- 1. Greeting menus live sends and we had none of. Texts are hotfixes 2026_12_06_31 (307855 is already in 2026_11_13_53).
--    npc_text id is 10000000 + menu, as in 2026_11_30_41.
--    Mordent Evenshade 253471 (Dire Maul entrance): menu 40943, 307135. Ashe Amberhall 257591 (Farholde): menu 42148, 307855.
--    Gretchen Mayberry 257087 (Farholde flight master): menu 43823, 318504, with live's flight option 141432.
--    Loremaster Dibbs 2277 (Southshore): menu 44186, 321010. This redoes 2026_12_01_40, which 2026_12_01_41 took back because the
--    text was missing then; the 5 December cache has it.
--    Mordent's "What is this place?" (137862) and Ashe's "Tell me about Farholde." (138172) options are left out: Karrz did not
--    click them, so the page each opens is not known. "I need a ride." is the English our other flight masters use with the same
--    Russian text.
DELETE FROM `npc_text` WHERE `ID` IN (10040943,10042148,10043823,10044186);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10040943,1,0,0,0,0,0,0,0,307135,0,0,0,0,0,0,0,71139),
(10042148,1,0,0,0,0,0,0,0,307855,0,0,0,0,0,0,0,71139),
(10043823,1,0,0,0,0,0,0,0,318504,0,0,0,0,0,0,0,71139),
(10044186,1,0,0,0,0,0,0,0,321010,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (40943,42148,43823,44186);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(40943,10040943,71139),
(42148,10042148,71139),
(43823,10043823,71139),
(44186,10044186,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 43823;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(43823,141432,0,2,'I need a ride.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 43823 AND `locale` = 'ruRU';
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`locale`,`OptionText`,`BoxText`) VALUES
(43823,0,'ruRU','Мне нужен транспорт.',NULL);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (253471,257591,257087,2277);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(253471,40943,71139),
(257591,42148,71139),
(257087,43823,71139),
(2277,44186,71139);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (253471,257591,257087,2277);

-- 2. Rix Xizzix <Lost and Found> (214954, Booty Bay): live has him standing on the docks; we had no creature of that kind.
--    From the capture: level 45, faction 35, warrior, male, display 116260, main hand 12856, flags quest giver + vendor + repair
--    (live also sends gossip, left off: no menu was captured). From the cache: name, title, CreatureDifficultyID 264417, health
--    modifier 1.02. The template is a copy of his kinsman Pix Xizzix 227853 with these values over it.
--    INFERRED: his vendor list and quests are not known (Karrz did not open him), so he only repairs for now.
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1206b_rix`;
CREATE TEMPORARY TABLE `tmp_snf1206b_rix` SELECT * FROM `creature_template` WHERE `entry` = 227853;
DELETE FROM `creature_template` WHERE `entry` = 214954;
UPDATE `tmp_snf1206b_rix` SET `entry` = 214954, `name` = 'Rix Xizzix', `subname` = 'Lost and Found', `faction` = 35, `npcflag` = 4226, `unit_class` = 1, `unit_flags` = 0, `unit_flags2` = 0, `unit_flags3` = 0, `ScriptName` = '', `AIName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_snf1206b_rix`;
DROP TEMPORARY TABLE `tmp_snf1206b_rix`;
DROP TEMPORARY TABLE IF EXISTS `tmp_snf1206b_rix_difficulty`;
CREATE TEMPORARY TABLE `tmp_snf1206b_rix_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 227853 AND `DifficultyID` = 0;
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 214954;
UPDATE `tmp_snf1206b_rix_difficulty` SET `Entry` = 214954, `CreatureDifficultyID` = 264417, `HealthModifier` = 1.02, `LootID` = 0, `PickPocketLootID` = 0, `SkinLootID` = 0, `GoldMin` = 0, `GoldMax` = 0;
INSERT INTO `creature_template_difficulty` SELECT * FROM `tmp_snf1206b_rix_difficulty`;
DROP TEMPORARY TABLE `tmp_snf1206b_rix_difficulty`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 214954;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (214954,0,116260,1,1,71139);
DELETE FROM `creature_equip_template` WHERE `CreatureID` = 214954;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES (214954,1,12856,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_classic_level` WHERE `entry` = 214954;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (214954,45,45);
DELETE FROM `creature` WHERE `guid` = 48176054;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48176054,214954,0,33,35,'0',0,0,0,-1,0,1,-14391.444,398.887,6.454,1.7332,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139);

-- 3. Creature factions live sends (each kind seen with one value only, standing in the world, not summoned, charmed or created by
--    anyone). The Theramore guards are still left out (see 2026_12_06_30).
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=4702;                       -- Ancient Kodo, ours 15
UPDATE `creature_template` SET `faction`=3596 WHERE `entry` IN (11559,254283,254284);   -- Outcast Necromancer (16), Scout (133), Marauder (7)
UPDATE `creature_template` SET `faction`=121  WHERE `entry`=176546;                     -- Call for Help Trigger, ours 16
UPDATE `creature_template` SET `faction`=120  WHERE `entry` IN (215643,260873);         -- Tokal, Dudd Fizzlescroll, ours 35
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=227853;                     -- Pix Xizzix, ours 120
UPDATE `creature_template` SET `faction`=104  WHERE `entry`=249399;                     -- Brave Bentzel, ours 29
UPDATE `creature_template` SET `faction`=14   WHERE `entry` IN (252711,253394);         -- Decrepit Pylon Protector, Corpsefeeder, ours 133
UPDATE `creature_template` SET `faction`=133  WHERE `entry` IN (253097,253136,253139);  -- Mirda (12), Orgrul (7), Gorhak (35)
UPDATE `creature_template` SET `faction`=132  WHERE `entry`=253431;                     -- Gelkis Captive, ours 7
UPDATE `creature_template` SET `faction`=1354 WHERE `entry`=253471;                     -- Mordent Evenshade, ours 35
UPDATE `creature_template` SET `faction`=111  WHERE `entry` IN (253524,253526,253533);  -- Bristleback Nomad, Skullcrusher (39), Frightened Bristleback Child (16)
UPDATE `creature_template` SET `faction`=14   WHERE `entry` IN (254490,255678,263718);  -- Desolace Bone Worm (16), Quolga the Wise (35), Bristleback Bodyguard (16)
UPDATE `creature_template` SET `faction`=3657 WHERE `entry`=256831;                     -- Apprentice Claire, ours 12
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=257281;                     -- Sos'mol, ours 471
UPDATE `creature_template` SET `faction`=19   WHERE `entry` IN (257900,259179,270532);  -- Redridge Prisoner x2, Redridge Thug, ours 16
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=260931;                     -- Clubtoe, ours 29
UPDATE `creature_template` SET `faction`=190  WHERE `entry`=264149;                     -- Unstable Mana Rift, ours 7
UPDATE `creature_template` SET `faction`=35   WHERE `entry` IN (267683,267684,267687,267688); -- Red, Green, Blue, Unpainted Mechanostrider, ours 55
UPDATE `creature_template` SET `faction`=35   WHERE `entry` IN (268313,268314,268316,268318); -- Black Stallion, Brown Horse, Chestnut Mare, Pinto, ours 190
UPDATE `creature_template` SET `faction`=35   WHERE `entry` IN (276734,276735,276736);  -- Swift White, Yellow, Green Mechanostrider, ours 189
UPDATE `creature_template` SET `faction`=38   WHERE `entry`=268558;                     -- Chakuyak, ours 111
UPDATE `creature_template` SET `faction`=80   WHERE `entry`=270844;                     -- Sylessa Duskwhisper, ours 55
UPDATE `creature_template` SET `faction`=121  WHERE `entry` IN (274931,274944);         -- Elril Everlight (35), Zeth Darkleaf (188)
UPDATE `creature_template` SET `faction`=12   WHERE `entry`=276799;                     -- Gabrandal Matters, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=55   WHERE `entry`=277287;                     -- Dwyer, ours 12
