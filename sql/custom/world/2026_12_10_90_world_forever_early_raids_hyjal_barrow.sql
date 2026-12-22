-- WoW Forever: EARLY Hyjal Summit (map 2981, 20 players, 13 bosses) and The Barrow Deeps (map 3052, 10 players, 8 bosses), the
-- two raids live opened on 9 Dec 2026. No sniff of either raid exists yet, so this is a first playable version:
--  * real (client 71346 with the live keys): the maps, navmesh and area ids, the difficulties (MapDifficulty 6007/6346 Hyjal,
--    6197/6347 Barrow), the encounter list (DungeonEncounter 3337-3349, 3483-3491), the boss spells named below.
--  * real (public loot reads, upstream-watch/raid-loot-0216.tsv): which items each boss drops; tier tokens Kathris / Stillwind.
--  * real (DBM-Vanilla): Chillhowl 259867, Well of Sorrow 259866 and their spell timers.
--  * STAND-INS (every other boss): our own entries 8387000-8387026 with the boss's name, a look borrowed from an existing model,
--    melee and one or two spells. Replace each with the real creature and fight when live data appears.
--  * INFERRED (our guesses, every row says so): every spot, the boss order on the map, health/damage (vanilla multipliers in
--    the ZG range for Hyjal, a bit above UBRS for Barrow), how many items drop, gold, the ways in and out.
-- Loot: Hyjal bosses drop 2 rolls from their list (1 for short lists), Barrow bosses 1; Kathris and Stillwind add one tier
-- token. Bosses with no known drops drop gold only. Spawn guids 48181000-48181099, loot references 48181800-48181899.
-- Safe to run again.

-- the instances
DELETE FROM `instance_template` WHERE `map` IN (2981,3052);
INSERT INTO `instance_template` (`map`,`parent`,`script`) VALUES
(2981,0,'classic_instance_hyjal_summit'),
(3052,0,'classic_instance_barrow_deeps');

-- boss templates (stand-ins 8387000-8387026; Chillhowl and Well of Sorrow use their live ids from DBM)
DELETE FROM `creature_template` WHERE `entry` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(8387000,0,0,'Bandalar',NULL,'Summit Guardian',NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387001,0,0,'Old Gloomlurker',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387002,0,0,'Time-Lost Battalion',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387003,0,0,'Sylvestris Dusksong',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387004,0,0,'Stormwraith',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387005,0,0,'Anara Chillwind',NULL,'Priestess of the Eclipse',NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387006,0,0,'Elder Minderel',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387007,0,0,'Tracker Stillwind',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387008,0,0,'Ancient of Decay',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387009,0,0,'Gharalis the Abyssal',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387010,0,0,'Kathris the Haunted',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,6,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387011,0,0,'Council of Thorns',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387012,0,0,'Council of Thorns',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387013,0,0,'Council of Thorns',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387014,0,0,'Nythus the Dreambound',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,2,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387015,0,0,'The Wild King',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(259867,0,0,'Chillhowl',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(259866,0,0,'Well of Sorrow',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387020,0,0,'Amethrax',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,4,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387021,0,0,'Khalith the Dreadspinner',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387022,0,0,'Elder Tangleclaw',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387023,0,0,'Ravus',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387024,0,0,'Darlissa',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387025,0,0,'Del''lynar Songwood',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0),
(8387026,0,0,'Sonya Darkhallow',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,3,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,0,0,0,1,0,1,'',NULL,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(8387000,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387000,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387001,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387001,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387002,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387002,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387003,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387003,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387004,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(8387005,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387005,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387006,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387006,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387007,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387007,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387008,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387008,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387009,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387009,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387010,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387010,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387011,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387012,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(8387013,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(8387014,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(8387015,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,100000,150000,0,0,0,0,0,0,0,0,0),
(259867,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,259867,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(259866,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,259866,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387020,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387020,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387021,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387021,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387022,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,8387022,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387023,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387024,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(8387025,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,50000,80000,0,0,0,0,0,0,0,0,0),
(8387026,0,0,0,0,0,1.0,1.0,1.0,1.0,0,4,0,0,0,0,0,50000,80000,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(8387000,0,118592,1.0,1.0,0),
(8387001,0,5987,1.0,1.0,0),
(8387002,0,148009,1.0,1.0,0),
(8387003,0,148339,1.0,1.0,0),
(8387004,0,6756,1.0,1.0,0),
(8387005,0,137682,1.0,1.0,0),
(8387006,0,144878,1.0,1.0,0),
(8387007,0,11774,1.0,1.0,0),
(8387008,0,129894,1.0,1.0,0),
(8387009,0,148451,1.0,1.0,0),
(8387010,0,10728,1.0,1.0,0),
(8387011,0,3024,1.0,1.0,0),
(8387012,0,2281,1.0,1.0,0),
(8387013,0,864,1.0,1.0,0),
(8387014,0,114765,1.0,1.0,0),
(8387015,0,12236,1.0,1.0,0),
(259867,0,6767,1.0,1.0,0),
(259866,0,5562,1.0,1.0,0),
(8387020,0,119313,1.0,1.0,0),
(8387021,0,2424,1.0,1.0,0),
(8387022,0,1012,1.0,1.0,0),
(8387023,0,2878,1.0,1.0,0),
(8387024,0,2011,1.0,1.0,0),
(8387025,0,2723,1.0,1.0,0),
(8387026,0,146979,1.0,1.0,0);
DELETE FROM `creature_classic_level` WHERE `entry` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(8387000,63,63),
(8387001,63,63),
(8387002,63,63),
(8387003,63,63),
(8387004,63,63),
(8387005,63,63),
(8387006,63,63),
(8387007,63,63),
(8387008,63,63),
(8387009,63,63),
(8387010,63,63),
(8387011,63,63),
(8387012,63,63),
(8387013,63,63),
(8387014,63,63),
(8387015,63,63),
(259867,63,63),
(259866,63,63),
(8387020,63,63),
(8387021,63,63),
(8387022,63,63),
(8387023,63,63),
(8387024,63,63),
(8387025,63,63),
(8387026,63,63);
-- vanilla stat formulas (a row here selects them): health/damage x base of level 63 (INFERRED: Mandokir is 140/21.25, Hakkar 270/20, Drakkisath 25/10.4)
DELETE FROM `creature_classic_stats` WHERE `entry` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_classic_stats` (`entry`,`health_multiplier`,`mana_multiplier`,`armor_multiplier`,`damage_multiplier`,`damage_variance`) VALUES
(8387000,130,1,1,17,0.14),
(8387001,130,1,1,17,0.14),
(8387002,140,1,1,17,0.14),
(8387003,90,3,1,16,0.14),
(8387004,60,1,1,14,0.14),
(8387005,140,3,1,17,0.14),
(8387006,140,3,1,17,0.14),
(8387007,140,1,1,18,0.14),
(8387008,150,1,1,18,0.14),
(8387009,160,3,1,19,0.14),
(8387010,160,3,1,19,0.14),
(8387011,70,1,1,14,0.14),
(8387012,70,3,1,13,0.14),
(8387013,70,1,1,14,0.14),
(8387014,180,3,1,20,0.14),
(8387015,270,1,1,22,0.14),
(259867,60,1,1,11,0.14),
(259866,70,3,1,10,0.14),
(8387020,80,1,1,12,0.14),
(8387021,70,1,1,11,0.14),
(8387022,75,3,1,12,0.14),
(8387023,45,1,1,10,0.14),
(8387024,40,3,1,8,0.14),
(8387025,90,1,1,13,0.14),
(8387026,110,1,1,14,0.14);

-- stand-in fights: melee plus the boss's own client spells where a simple one exists (timers INFERRED unless DBM is named)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8387000,0,0,0,'',0,0,100,0,8000,12000,14000,18000,0,'',11,1286702,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Bandalar - Smash on victim'),
(8387000,0,1,0,'',0,0,100,0,15000,20000,20000,25000,0,'',11,15588,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bandalar - Thunderclap'),
(8387001,0,0,0,'',4,0,100,0,0,0,0,0,0,'',11,1292160,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Gloomshroud on aggro'),
(8387001,0,1,0,'',0,0,100,0,10000,14000,18000,24000,0,'',11,1291712,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Old Gloomlurker - Head Smash on victim'),
(8387002,0,0,0,'',0,0,100,0,6000,9000,10000,14000,0,'',11,21390,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Multi-Shot on a random target'),
(8387002,0,1,0,'',0,0,100,0,12000,15000,15000,20000,0,'',11,13737,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Time-Lost Battalion - Mortal Strike on victim'),
(8387003,0,0,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1288524,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Spinning Glaive on victim'),
(8387004,0,0,0,'',0,0,100,0,10000,14000,14000,18000,0,'',11,1290464,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Stormwraith - Sonic Screech on a random target'),
(8387005,0,0,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1266642,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Frostbolt Volley'),
(8387005,0,1,0,'',0,0,100,0,20000,25000,25000,30000,0,'',11,1289447,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Frost Nova'),
(8387006,0,0,0,'',0,0,100,0,10000,14000,16000,20000,0,'',11,1266641,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Elder Minderel - Frost Breath on victim'),
(8387006,0,1,0,'',0,0,100,0,6000,9000,10000,14000,0,'',11,1293653,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Elder Minderel - Frost Blast on a random target'),
(8387007,0,0,0,'',0,0,100,0,6000,9000,9000,13000,0,'',11,21390,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Multi-Shot on a random target'),
(8387007,0,1,0,'',0,0,100,0,15000,20000,20000,25000,0,'',11,12024,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Tracker Stillwind - Net on a random target'),
(8387008,0,0,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1293183,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Thornspike on a random target'),
(8387008,0,1,0,'',0,0,100,0,14000,18000,18000,22000,0,'',11,1286702,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Smash on victim'),
(8387009,0,0,0,'',0,0,100,0,10000,14000,16000,20000,0,'',11,15245,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Shadow Bolt Volley'),
(8387009,0,1,0,'',0,0,100,0,12000,16000,16000,20000,0,'',11,13737,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Mortal Strike on victim'),
(8387010,0,0,0,'',0,0,100,0,25000,30000,30000,35000,0,'',11,1294620,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Aura of Fear on a random target'),
(8387010,0,1,0,'',0,0,100,0,8000,12000,10000,14000,0,'',11,1286301,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Kathris the Haunted - Soul Siphon on a random target'),
(8387011,0,0,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1293183,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Council of Thorns - Thornspike on a random target'),
(8387012,0,0,0,'',0,0,100,0,6000,9000,9000,12000,0,'',11,1293333,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Council of Thorns - Thorncurse on a random target'),
(8387013,0,0,0,'',0,0,100,0,5000,8000,8000,11000,0,'',11,15284,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Council of Thorns - Cleave on victim'),
(8387014,0,0,0,'',0,0,100,0,20000,25000,30000,35000,0,'',11,1269045,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Dreamfall'),
(8387014,0,1,0,'',0,0,100,0,8000,12000,10000,14000,0,'',11,15284,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Nythus the Dreambound - Cleave on victim'),
(8387015,0,0,0,'',0,0,100,0,10000,14000,18000,22000,0,'',11,1269603,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'The Wild King - Dire Laceration on victim'),
(8387015,0,1,0,'',0,0,100,0,30000,35000,40000,45000,0,'',11,1269585,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'The Wild King - Dreadful Screech'),
(259867,0,0,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1302623,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Chillhowl - Rime Slam on victim'),
(259867,0,1,0,'',0,0,100,0,43900,54900,50500,51100,0,'',11,1304936,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Chillhowl - Furious Smash on victim (DBM: 11 s into each Frigid Squall; Squall itself not used)'),
(259866,0,0,0,'',0,0,100,0,15200,23300,15200,23300,0,'',11,1293599,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Well of Sorrow - Hydraulic Press on victim (DBM timer)'),
(259866,0,1,0,'',0,0,100,0,22600,22600,24000,30000,0,'',11,1293569,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Well of Sorrow - Merciless Flood (DBM: first at 22.6 s)'),
(8387020,0,0,0,'',0,0,100,0,8000,12000,10000,14000,0,'',11,1300405,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Amethrax - Crystal Shock on a random target'),
(8387020,0,1,0,'',0,0,100,0,14000,18000,18000,22000,0,'',11,1286702,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Amethrax - Smash on victim'),
(8387021,0,0,0,'',0,0,100,0,6000,9000,9000,12000,0,'',11,1271513,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Khalith the Dreadspinner - Venom Spit on a random target'),
(8387021,0,1,0,'',0,0,100,0,15000,20000,20000,25000,0,'',11,1300432,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Khalith the Dreadspinner - Spider Web on a random target'),
(8387022,0,0,0,'',0,0,100,0,10000,14000,16000,20000,0,'',11,1291712,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Head Smash on victim'),
(8387022,0,1,0,'',0,0,100,0,15000,20000,20000,25000,0,'',11,15588,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Thunderclap'),
(8387023,0,0,0,'',0,0,100,0,6000,9000,8000,12000,0,'',11,15284,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Ravus - Cleave on victim'),
(8387024,0,0,0,'',0,0,100,0,4000,6000,6000,9000,0,'',11,9613,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Darlissa - Shadow Bolt on a random target'),
(8387024,0,1,0,'',0,0,100,0,15000,20000,25000,30000,0,'',11,6358,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Darlissa - Seduction on a random target'),
(8387025,0,0,0,'',0,0,100,0,6000,9000,9000,12000,0,'',11,21390,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Multi-Shot on a random target'),
(8387025,0,1,0,'',0,0,100,0,10000,14000,14000,18000,0,'',11,1288524,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Spinning Glaive on victim'),
(8387026,0,0,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1288524,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Spinning Glaive on victim'),
(8387026,0,1,0,'',0,0,100,0,5000,7000,7000,10000,0,'',11,15284,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Sonya Darkhallow - Cleave on victim');

-- boss spawns: every spot is a navmesh floor point on the piece of the map the raid is on (INFERRED spots; see the notes)
DELETE FROM `creature` WHERE `guid` BETWEEN 48181000 AND 48181099;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181000,8387000,2981,0,0,'242,255',0,0,0,-1,0,0,-4736.44,4703.38,1060.10,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Bandalar, the Verdant hub below the great hollow */,
(48181001,8387001,2981,0,0,'242,255',0,0,0,-1,0,0,-4969.60,4617.51,1150.46,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Old Gloomlurker, Verdant Labyrinth, north */,
(48181002,8387002,2981,0,0,'242,255',0,0,0,-1,0,0,-5017.96,4390.58,1134.10,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Time-Lost Battalion, Verdant Labyrinth, middle */,
(48181003,8387003,2981,0,0,'242,255',0,0,0,-1,0,0,-4965.27,4030.53,1174.42,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Sylvestris Dusksong, Verdant Labyrinth, east end */,
(48181004,8387004,2981,0,0,'242,255',0,0,0,-1,0,0,-4959.27,4036.53,1174.42,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Stormwraith, with Sylvestris */,
(48181005,8387005,2981,0,0,'242,255',0,0,0,-1,0,0,-4708.73,4051.47,1258.02,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Anara Chillwind, east heights */,
(48181006,8387006,2981,0,0,'242,255',0,0,0,-1,0,0,-5236.98,4159.38,1152.58,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Elder Minderel, south-east slopes */,
(48181007,8387007,2981,0,0,'242,255',0,0,0,-1,0,0,-5315.40,4964.07,1252.88,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Tracker Stillwind, Southern Peaks, way up */,
(48181008,8387008,2981,0,0,'242,255',0,0,0,-1,0,0,-4788.27,4589.87,1065.90,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Ancient of Decay, The Undergrove, rim of the great hollow */,
(48181009,8387009,2981,0,0,'242,255',0,0,0,-1,0,0,-5759.07,5130.13,1393.57,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Gharalis the Abyssal, Southern Peaks, south */,
(48181010,8387010,2981,0,0,'242,255',0,0,0,-1,0,0,-5485.60,5151.91,1335.06,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Kathris the Haunted, Southern Peaks, middle */,
(48181011,8387011,2981,0,0,'242,255',0,0,0,-1,0,0,-4995.27,5020.33,1043.35,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Council of Thorns, west hollow */,
(48181012,8387012,2981,0,0,'242,255',0,0,0,-1,0,0,-4989.27,5026.33,1043.35,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Council of Thorns, west hollow */,
(48181013,8387013,2981,0,0,'242,255',0,0,0,-1,0,0,-5001.27,5026.33,1043.35,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Council of Thorns, west hollow */,
(48181014,8387014,2981,0,0,'242,255',0,0,0,-1,0,0,-5557.33,5386.67,1412.70,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Nythus the Dreambound, Southern Peaks, high ground */,
(48181015,8387015,2981,0,0,'242,255',0,0,0,-1,0,0,-5696.44,5343.38,1354.19,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* The Wild King, Southern Peaks, far end (last boss) */,
(48181016,259867,3052,0,0,'243,256',0,0,0,-1,0,0,1041.07,577.87,659.06,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Chillhowl, first cave past the way in */,
(48181017,259866,3052,0,0,'243,256',0,0,0,-1,0,0,1226.67,288.00,530.02,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Well of Sorrow, the big round cavern */,
(48181018,8387020,3052,0,0,'243,256',0,0,0,-1,0,0,619.11,502.40,631.95,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Amethrax, south-west caves */,
(48181019,8387021,3052,0,0,'243,256',0,0,0,-1,0,0,318.58,265.96,598.62,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Khalith the Dreadspinner, far south cave (Silken Hollow) */,
(48181020,8387022,3052,0,0,'243,256',0,0,0,-1,0,0,420.85,19.20,643.10,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Elder Tangleclaw, south-east cave */,
(48181021,8387023,3052,0,0,'243,256',0,0,0,-1,0,0,565.33,-96.00,524.44,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Ravus, crypt, south room (Vordanar Prison) */,
(48181022,8387024,3052,0,0,'243,256',0,0,0,-1,0,0,586.67,-96.00,524.44,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Darlissa, crypt, south room */,
(48181023,8387025,3052,0,0,'243,256',0,0,0,-1,0,0,970.67,-96.00,524.44,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Dellynar Songwood, crypt, north room */,
(48181024,8387026,3052,0,0,'243,256',0,0,0,-1,0,0,1013.33,-458.67,265.84,0,604800,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0) /* Sonya Darkhallow, Vault of Chains, middle platform (last boss) */;

-- loot (lists: raid-loot-0216.tsv; drop count, gold and the name-hint items INFERRED)
DELETE FROM `reference_loot_template` WHERE `Entry` BETWEEN 48181800 AND 48181899;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181800,0,278496,0,0,1,1,1,1,'Bandalar: Starbreaker Gauntlets'),
(48181800,0,278202,0,0,1,1,1,1,'Bandalar: Dreampiercer'),
(48181800,0,278203,0,0,1,1,1,1,'Bandalar: Moonwoven Leggings'),
(48181800,0,278204,0,0,1,1,1,1,'Bandalar: Wildkeeper''s Cord'),
(48181800,0,278205,0,0,1,1,1,1,'Bandalar: Longwatch Handguards'),
(48181800,0,278206,0,0,1,1,1,1,'Bandalar: Dreamcaller''s Visage'),
(48181800,0,278207,0,0,1,1,1,1,'Bandalar: Ironoak Breastplate'),
(48181800,0,278208,0,0,1,1,1,1,'Bandalar: Seed of Eternity'),
(48181800,0,278209,0,0,1,1,1,1,'Bandalar: Bandalar''s Grasp'),
(48181800,0,278210,0,0,1,1,1,1,'Bandalar: Moonwake Bands'),
(48181800,0,278211,0,0,1,1,1,1,'Bandalar: Grovewalker Treads'),
(48181800,0,278212,0,0,1,1,1,1,'Bandalar: Mantle of the Greatstag'),
(48181800,0,278509,0,0,1,1,1,1,'Bandalar: Vest of the Lightless Sky'),
(48181800,0,278519,0,0,1,1,1,1,'Bandalar: Votive Ring'),
(48181801,0,278226,0,0,1,1,1,1,'Old Gloomlurker: Wand of Forgotten Wails'),
(48181801,0,278227,0,0,1,1,1,1,'Old Gloomlurker: Dreadmire Hatchet'),
(48181801,0,278413,0,0,1,1,1,1,'Old Gloomlurker: Mirewoven Mitts'),
(48181801,0,278414,0,0,1,1,1,1,'Old Gloomlurker: Miststalker Leggings'),
(48181801,0,278416,0,0,1,1,1,1,'Old Gloomlurker: Belt of Faded Steps'),
(48181801,0,278417,0,0,1,1,1,1,'Old Gloomlurker: Helm of the Murkwatch'),
(48181801,0,278418,0,0,1,1,1,1,'Old Gloomlurker: Suffocating Gauntlets'),
(48181801,0,278419,0,0,1,1,1,1,'Old Gloomlurker: Old Gloomlurker Eye'),
(48181801,0,278420,0,0,1,1,1,1,'Old Gloomlurker: Robe of Unseen Whispers'),
(48181801,0,278421,0,0,1,1,1,1,'Old Gloomlurker: Spaulders of Lost Paths'),
(48181801,0,278422,0,0,1,1,1,1,'Old Gloomlurker: Gloomhide Chestguard'),
(48181801,0,278424,0,0,1,1,1,1,'Old Gloomlurker: Girdle of the Drowned'),
(48181801,0,278425,0,0,1,1,1,1,'Old Gloomlurker: Patient Terror Pauldrons'),
(48181801,0,278426,0,0,1,1,1,1,'Old Gloomlurker: Gloomrunner''s Ring'),
(48181801,0,278514,0,0,1,1,1,1,'Old Gloomlurker: Shroud of Bygone Thrones'),
(48181802,0,278264,0,0,1,1,1,1,'Time-Lost Battalion: Vaelorian''s Clutches'),
(48181802,0,278266,0,0,1,1,1,1,'Time-Lost Battalion: Legionstriders'),
(48181802,0,278267,0,0,1,1,1,1,'Time-Lost Battalion: Legguards of the Last Stand'),
(48181802,0,278269,0,0,1,1,1,1,'Time-Lost Battalion: Basaltus'' Seal'),
(48181802,0,278526,0,0,1,1,1,1,'Time-Lost Battalion: Pauldrons of Zin-Azshari'),
(48181803,0,278278,0,0,1,1,1,1,'Sylvestris Dusksong: Libram of the Wild Sky'),
(48181803,0,278220,0,0,1,1,1,1,'Sylvestris Dusksong: Stormwraith''s Talon (INFERRED: name hint)'),
(48181803,0,278294,0,0,1,1,1,1,'Sylvestris Dusksong: Dusksong Dungarees (INFERRED: name hint)'),
(48181804,0,278500,0,0,1,1,1,1,'Anara Chillwind: Convergence Plate'),
(48181804,0,278221,0,0,1,1,1,1,'Anara Chillwind: Eventide Blade'),
(48181804,0,278299,0,0,1,1,1,1,'Anara Chillwind: Robe of Veiled Stars'),
(48181804,0,278301,0,0,1,1,1,1,'Anara Chillwind: Phasewalkers'),
(48181804,0,278302,0,0,1,1,1,1,'Anara Chillwind: Crown of the Crescent Hunt'),
(48181804,0,278303,0,0,1,1,1,1,'Anara Chillwind: Shattering Star Girdle'),
(48181804,0,278304,0,0,1,1,1,1,'Anara Chillwind: Prism of Duality'),
(48181804,0,278305,0,0,1,1,1,1,'Anara Chillwind: Wand of Pale Light'),
(48181804,0,278306,0,0,1,1,1,1,'Anara Chillwind: Moonstep Slippers'),
(48181804,0,278309,0,0,1,1,1,1,'Anara Chillwind: Starfall Leggings'),
(48181805,0,278312,0,0,1,1,1,1,'Elder Minderel: Frozen Shoulderpads'),
(48181805,0,278480,0,0,1,1,1,1,'Elder Minderel: Foreststalker Treads'),
(48181805,0,278320,0,0,1,1,1,1,'Elder Minderel: Waistband of Ala''ro (INFERRED: name hint)'),
(48181806,0,278224,0,0,1,1,1,1,'Tracker Stillwind: Yjn''raathma, Sword of the Still Wind'),
(48181806,0,278451,0,0,1,1,1,1,'Tracker Stillwind: Crown of Vigilance'),
(48181807,0,278251,0,0,1,1,1,1,'Ancient of Decay: Blightbark Hauberk'),
(48181807,0,279485,0,0,1,1,1,1,'Ancient of Decay: Gloves of Unbound Thought'),
(48181808,0,278504,0,0,1,1,1,1,'Gharalis the Abyssal: Gharalis'' Nightmare'),
(48181808,0,278228,0,0,1,1,1,1,'Gharalis the Abyssal: Halberd of Regret'),
(48181808,0,278428,0,0,1,1,1,1,'Gharalis the Abyssal: Cincture of Possession'),
(48181808,0,278430,0,0,1,1,1,1,'Gharalis the Abyssal: Rothide Handguards'),
(48181808,0,278431,0,0,1,1,1,1,'Gharalis the Abyssal: Pauldrons of the Hollow God'),
(48181808,0,278432,0,0,1,1,1,1,'Gharalis the Abyssal: Helm of the Empty Vessel'),
(48181808,0,278433,0,0,1,1,1,1,'Gharalis the Abyssal: Loop of Lingering Echoes'),
(48181808,0,278434,0,0,1,1,1,1,'Gharalis the Abyssal: Specterskin Bracers'),
(48181808,0,278435,0,0,1,1,1,1,'Gharalis the Abyssal: Bands of the Abyss'),
(48181808,0,278436,0,0,1,1,1,1,'Gharalis the Abyssal: Leggings of Borrowed Flesh'),
(48181808,0,278438,0,0,1,1,1,1,'Gharalis the Abyssal: Soulwake Gauntlets'),
(48181808,0,278439,0,0,1,1,1,1,'Gharalis the Abyssal: Monolith Sabatons'),
(48181808,0,278440,0,0,1,1,1,1,'Gharalis the Abyssal: Totem of The Undergrove'),
(48181808,0,278442,0,0,1,1,1,1,'Gharalis the Abyssal: Sunken Spaulders'),
(48181808,0,279491,0,0,1,1,1,1,'Gharalis the Abyssal: Stagspeaker Sash'),
(48181808,0,280206,0,0,1,1,1,1,'Gharalis the Abyssal: Abysswalker Greathammer'),
(48181809,0,278449,0,0,1,1,1,1,'Kathris the Haunted: Tunic of the Restless'),
(48181809,0,278450,0,0,1,1,1,1,'Kathris the Haunted: Phantomspeaker Mask'),
(48181809,0,278463,0,0,1,1,1,1,'Kathris the Haunted: Shriekstep Slippers'),
(48181810,0,279493,0,0,1,1,1,1,'Chillhowl: Chillhowl''s Dominion'),
(48181810,0,278555,0,0,1,1,1,1,'Chillhowl: Deepscar Knucklebreaker'),
(48181810,0,278611,0,0,1,1,1,1,'Chillhowl: Legguards of Bitter Cold'),
(48181810,0,278657,0,0,1,1,1,1,'Chillhowl: Deepwell Armguards'),
(48181811,0,278932,0,0,1,1,1,1,'Well of Sorrow: Undertow Legplates'),
(48181812,0,278914,0,0,1,1,1,1,'Amethrax: Crystalheart Skullcap'),
(48181812,0,278918,0,0,1,1,1,1,'Amethrax: Gemcutter''s Grips'),
(48181812,0,278920,0,0,1,1,1,1,'Amethrax: Talusguard Legplates'),
(48181812,0,278921,0,0,1,1,1,1,'Amethrax: Ring of Violet Diamonds'),
(48181813,0,278664,0,0,1,1,1,1,'Khalith the Dreadspinner: Gallowsbough'),
(48181813,0,278934,0,0,1,1,1,1,'Khalith the Dreadspinner: Dreadspun Legwraps'),
(48181813,0,278936,0,0,1,1,1,1,'Khalith the Dreadspinner: Mask of the Dreadmother'),
(48181813,0,278938,0,0,1,1,1,1,'Khalith the Dreadspinner: Venomclasp Gauntlets'),
(48181813,0,278939,0,0,1,1,1,1,'Khalith the Dreadspinner: The Hanging Thread'),
(48181813,0,278942,0,0,1,1,1,1,'Khalith the Dreadspinner: Gravesilk Mantle'),
(48181814,0,278668,0,0,1,1,1,1,'Elder Tangleclaw: The Tangleclaw'),
(48181814,0,278669,0,0,1,1,1,1,'Elder Tangleclaw: Blackmaw Chopper'),
(48181814,0,278958,0,0,1,1,1,1,'Elder Tangleclaw: Greatbear Legguards'),
(48181814,0,278960,0,0,1,1,1,1,'Elder Tangleclaw: Crown of the Blackmaw'),
(48181814,0,278962,0,0,1,1,1,1,'Elder Tangleclaw: Omenfur Pelt'),
(48181814,0,278963,0,0,1,1,1,1,'Elder Tangleclaw: Totem of Elders');
DELETE FROM `creature_loot_template` WHERE `Entry` IN (8387000,8387001,8387002,8387003,8387004,8387005,8387006,8387007,8387008,8387009,8387010,8387011,8387012,8387013,8387014,8387015,259867,259866,8387020,8387021,8387022,8387023,8387024,8387025,8387026);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387000,1,48181800,100,0,1,0,2,2,'Bandalar: 2 item(s) from the list each kill (count INFERRED)'),
(8387001,1,48181801,100,0,1,0,2,2,'Old Gloomlurker: 2 item(s) from the list each kill (count INFERRED)'),
(8387002,1,48181802,100,0,1,0,2,2,'Time-Lost Battalion: 2 item(s) from the list each kill (count INFERRED)'),
(8387003,1,48181803,100,0,1,0,1,1,'Sylvestris Dusksong: 1 item(s) from the list each kill (count INFERRED)'),
(8387005,1,48181804,100,0,1,0,2,2,'Anara Chillwind: 2 item(s) from the list each kill (count INFERRED)'),
(8387006,1,48181805,100,0,1,0,1,1,'Elder Minderel: 1 item(s) from the list each kill (count INFERRED)'),
(8387007,1,48181806,100,0,1,0,1,1,'Tracker Stillwind: 1 item(s) from the list each kill (count INFERRED)'),
(8387007,0,279040,0,0,1,2,1,1,'Tracker Stillwind: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387007,0,279041,0,0,1,2,1,1,'Tracker Stillwind: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387007,0,279042,0,0,1,2,1,1,'Tracker Stillwind: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387008,1,48181807,100,0,1,0,1,1,'Ancient of Decay: 1 item(s) from the list each kill (count INFERRED)'),
(8387009,1,48181808,100,0,1,0,2,2,'Gharalis the Abyssal: 2 item(s) from the list each kill (count INFERRED)'),
(8387010,1,48181809,100,0,1,0,1,1,'Kathris the Haunted: 1 item(s) from the list each kill (count INFERRED)'),
(8387010,0,279028,0,0,1,2,1,1,'Kathris the Haunted: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387010,0,279029,0,0,1,2,1,1,'Kathris the Haunted: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387010,0,279030,0,0,1,2,1,1,'Kathris the Haunted: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(259867,1,48181810,100,0,1,0,1,1,'Chillhowl: 1 item(s) from the list each kill (count INFERRED)'),
(259866,1,48181811,100,0,1,0,1,1,'Well of Sorrow: 1 item(s) from the list each kill (count INFERRED)'),
(8387020,1,48181812,100,0,1,0,1,1,'Amethrax: 1 item(s) from the list each kill (count INFERRED)'),
(8387021,1,48181813,100,0,1,0,1,1,'Khalith the Dreadspinner: 1 item(s) from the list each kill (count INFERRED)'),
(8387022,1,48181814,100,0,1,0,1,1,'Elder Tangleclaw: 1 item(s) from the list each kill (count INFERRED)');

-- the ways in and out (INFERRED spots). Hyjal Summit: beside Thisalee Crow at the Nordrassil summit (Mount Hyjal, map 1).
-- The Barrow Deeps: the "Instance Portal" (630538) live has in Blackmaw Hold next to Varrox (map 2974, guid 48142039).
DELETE FROM `world_safe_locs` WHERE `ID` IN (1104149,1104150,1104151,1104152);
INSERT INTO `world_safe_locs` (`ID`,`MapID`,`LocX`,`LocY`,`LocZ`,`Facing`,`Comment`) VALUES
(1104149,2981,-4628.53,4853.96,1139.6,3.14,'Hyjal Summit (raid) - entrance inside (INFERRED)'),
(1104150,1,5150.0,-3319.2,1641.0,3.14,'Hyjal Summit (raid) - exit outside, by Thisalee Crow (INFERRED)'),
(1104151,3052,1111.36,692.85,680.1,3.9,'The Barrow Deeps (raid) - entrance inside (INFERRED)'),
(1104152,2974,3510.5,3035.2,-60.1,3.996,'The Barrow Deeps (raid) - exit outside, by the Blackmaw Hold portal (INFERRED)');
DELETE FROM `areatrigger_template` WHERE `IsCustom` = 1 AND `Id` BETWEEN 48181900 AND 48181903;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(48181900,1,0,0,0,0),
(48181901,1,0,0,0,0),
(48181902,1,0,0,0,0),
(48181903,1,0,0,0,0);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom` = 1 AND `AreaTriggerId` BETWEEN 48181900 AND 48181903;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(48181900,1,2,1104149,5),
(48181901,1,2,1104150,5),
(48181902,1,2,1104151,5),
(48181903,1,2,1104152,5);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom` = 1 AND `Id` BETWEEN 48181900 AND 48181903;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(48181900,1,48181900,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,0,5,5,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0),
(48181901,1,48181901,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,0,4,4,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0),
(48181902,1,48181902,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,0,3,3,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0),
(48181903,1,48181903,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,0,4,4,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0);
DELETE FROM `areatrigger` WHERE `SpawnId` BETWEEN 48181900 AND 48181903;
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48181900,48181900,1,1,'0',5166.0,-3319.2,1641.0,0,1,0,0,'','Hyjal Summit - raid entrance (Nordrassil summit by Thisalee Crow, INFERRED spot)',0),
(48181901,48181901,1,2981,'242,255',-4595.73,4861.27,1158.6,0,1,0,0,'','Hyjal Summit (raid) - exit (INFERRED spot)',0),
(48181902,48181902,1,2974,'1,201',3515.10,3040.47,-60.1,0,1,0,0,'','The Barrow Deeps - raid entrance (Blackmaw Hold portal 630538)',0),
(48181903,48181903,1,3052,'243,256',1154.93,723.11,685.5,0,1,0,0,'','The Barrow Deeps (raid) - exit (INFERRED spot)',0);

-- ghosts: Hyjal to the Mount Hyjal crater graveyard (nearest to Nordrassil), Barrow to the Blackmaw Hold one
DELETE FROM `graveyard_zone` WHERE `GhostZone` IN (16597,16871);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES
(1742,16597,'Hyjal Summit (raid) - Mount Hyjal, Crater GY'),
(630,16871,'The Barrow Deeps (raid) - Azshara, Bitter Reaches GY');

-- .tele
DELETE FROM `game_tele` WHERE `id` IN (2362,2363,2364,2365) OR `name` IN ('HyjalSummit','HyjalSummitEntrance','BarrowDeeps','BarrowDeepsEntrance');
INSERT INTO `game_tele` (`id`,`position_x`,`position_y`,`position_z`,`orientation`,`map`,`name`) VALUES
(2362,-4628.53,4853.96,1139.6,3.14,2981,'HyjalSummit'),
(2363,5150.0,-3319.2,1641.0,3.14,1,'HyjalSummitEntrance'),
(2364,1111.36,692.85,680.1,3.9,3052,'BarrowDeeps'),
(2365,3510.5,3035.2,-60.1,3.996,2974,'BarrowDeepsEntrance');
