-- WoW Forever: "An Epic Ride" (99217, Harb Clawhoof 3685, Bloodhoof Village) asks the player to inspect the three armored
-- riding kodos (talk-to objectives 276877 Great Gray Kodo, 276876 Great Brown Kodo, 276879 Great White Kodo). Their spawns
-- (47600067-47600069, 2026_11_20_77) were added, but no update ever gave them a creature_template, so the server skipped the
-- spawns at load and the quest could not be finished. Templates here are copies of the other Horde mount showcase,
-- Swift Gray Wolf 276805 (sniffed, gossip flag so the talk-to credit fires), with the kodo names and the models the game's
-- own Great Brown/Gray/White Kodo creatures use (14578, 14579, 14349). Level, faction and flags follow the wolf (estimated).
-- Safe to run again: only creates rows that are still missing.
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT n.`entry`,0,0,n.`name`,NULL,NULL,NULL,NULL,w.`RequiredExpansion`,0,w.`faction`,w.`npcflag`,w.`speed_walk`,w.`speed_run`,w.`scale`,w.`Classification`,w.`dmgschool`,w.`BaseAttackTime`,w.`RangeAttackTime`,w.`BaseVariance`,w.`RangeVariance`,w.`unit_class`,w.`unit_flags`,w.`unit_flags2`,w.`unit_flags3`,0,0,w.`type`,0,'',0,w.`ExperienceModifier`,0,w.`movementId`,0,0,w.`RegenHealth`,0,0,'',NULL,-1
FROM (SELECT 276876 AS `entry`, 'Great Brown Kodo' AS `name` UNION ALL SELECT 276877, 'Great Gray Kodo' UNION ALL SELECT 276879, 'Great White Kodo') n
JOIN `creature_template` w ON w.`entry`=276805
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry`=n.`entry`);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`)
SELECT n.`entry`,0,n.`display`,1,1,-1
FROM (SELECT 276876 AS `entry`, 14578 AS `display` UNION ALL SELECT 276877, 14579 UNION ALL SELECT 276879, 14349) n
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_model` m WHERE m.`CreatureID`=n.`entry`);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`)
SELECT n.`entry`,0,w.`LevelScalingDeltaMin`,w.`LevelScalingDeltaMax`,w.`ContentTuningID`,w.`HealthScalingExpansion`,w.`HealthModifier`,w.`ManaModifier`,w.`ArmorModifier`,w.`DamageModifier`,0,w.`TypeFlags`,w.`TypeFlags2`,w.`TypeFlags3`,0,0,0,0,0,w.`StaticFlags1`,w.`StaticFlags2`,w.`StaticFlags3`,w.`StaticFlags4`,w.`StaticFlags5`,w.`StaticFlags6`,w.`StaticFlags7`,w.`StaticFlags8`,-1
FROM (SELECT 276876 AS `entry` UNION ALL SELECT 276877 UNION ALL SELECT 276879) n
JOIN `creature_template_difficulty` w ON w.`Entry`=276805 AND w.`DifficultyID`=0
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry`=n.`entry` AND d.`DifficultyID`=0);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`)
SELECT n.`entry`,w.`level_min`,w.`level_max`
FROM (SELECT 276876 AS `entry` UNION ALL SELECT 276877 UNION ALL SELECT 276879) n
JOIN `creature_classic_level` w ON w.`entry`=276805
WHERE NOT EXISTS (SELECT 1 FROM `creature_classic_level` l WHERE l.`entry`=n.`entry`);
