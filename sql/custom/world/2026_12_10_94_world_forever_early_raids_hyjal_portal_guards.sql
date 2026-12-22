-- Hyjal Summit (raid 2981): the three hostile guards live has at the Instance Portal 630537 on Mount Hyjal (map 1), from a
-- 10 Dec 2026 live sniff (WowPacketParser rows). Live values: level 61, faction 16, elite, ContentTuning 6773, health modifier
-- 11 / 12 (seen at 49456 / 53952 hp), aura 1264628 on all three, equipment, displays. They take the Forever health/damage
-- path (no creature_classic_stats row), like other live-only creatures.
-- INFERRED: behaviour (plain melee, no spells seen) and movement (live moved them only a few yards: wander 3 instead of WPP's
-- "possible waypoints"); respawn 120 s as sniffed. The Lifts (250943/250967) and the Glaive Thrower are left out: the walk to
-- the portal does not need them.

DELETE FROM `creature_template` WHERE `entry` IN (280917,280918);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(280917,0,0,'Doomed Naturalist',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,0.97,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,6,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71346),
(280918,0,0,'Forlorn Sentinel',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.142857,1.05,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,6,0,'',0,1.0,0,0,0,0,1,0,0,'',NULL,71346);

DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (280917,280918);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(280917,0,0,0,6773,0,11,1,1,1,365131,2097224,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71346),
(280918,0,0,0,6773,0,12,1,1,1,365132,2097224,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71346);

DELETE FROM `creature_template_model` WHERE `CreatureID` IN (280917,280918);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(280917,0,142453,1.25,1,71346),
(280917,1,142454,1.25,1,71346),
(280918,0,142449,1.25,1,71346),
(280918,1,142448,1.25,1,71346),
(280918,2,142447,1.25,1,71346),
(280918,3,142446,1.25,1,71346);

DELETE FROM `creature_classic_level` WHERE `entry` IN (280917,280918);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(280917,61,61),
(280918,61,61);

DELETE FROM `creature_template_addon` WHERE `entry` IN (280917,280918);
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES
(280917,'1264628'),
(280918,'1264628');

DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (280917,280918);
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(280917,1,12322,0,0,0,0,0,0,0,0,71346),
(280918,1,5598,0,0,0,0,0,0,0,0,71346);

DELETE FROM `creature` WHERE `guid` BETWEEN 48181101 AND 48181103;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48181101,280918,1,616,16853,'0',0,0,0,-1,0,1,4861.337,-3351.8215,1180.3665,1.9373,120,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71346) /* Forlorn Sentinel by the Hyjal Summit portal */,
(48181102,280918,1,616,16853,'0',0,0,0,-1,0,1,4871.4395,-3348.2544,1180.4155,1.9373,120,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71346) /* Forlorn Sentinel by the Hyjal Summit portal */,
(48181103,280917,1,616,16853,'0',0,0,0,-1,0,1,4872.6416,-3368.3762,1182.3907,5.3925,120,3,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,71346) /* Doomed Naturalist by the Hyjal Summit portal */;
