-- WoW Forever: 96018 Powering the Pylons (Mordent Evenshade 253471, Shen'dralas), the last missing quest of the Shen'dralas
-- chain (bug row 399; 92914 -> 96010 -> 96018 -> 93016). 96010 already names it as its next quest.
--   Quest record, objectives and texts: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
--   (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf (quests and texts, live
--   build 71309). Changed: converted to our tables.
--   How it plays (Wowhead WoW Forever comments + client spell data): take the Mana Sieve (255662) from the bowl on the temple's
--   upper floor (object 584729, already spawned); Unstable Mana Rifts (264149) throw mana orbs around them (their aura 1291644
--   fires 1291646 every 3 s, a missile to a random spot 5-15 yd away that makes area trigger 39986 for 4 s); running into an
--   orb with the sieve gives a Coalesced Mana Crystal (255667, the reagent of the Pile of Pylon Parts spell 1289727); the
--   pylons give their credits on that spell (2026_11_27_20). A rift lives 5 minutes (its aura) and comes back 2 minutes later.
--   Rift spots: the Wowhead map pins of 264149 turned into world coordinates with a fit on EG Link player positions in
--   Shen'dralas (uiMap 2652, error < 0.2 yd), pins within 10 yd merged: 16 rifts. Height: the rift script puts itself
--   1.5 yd over the ground when it first appears (the z below is the nearest known spawn's, only a starting point).
-- ESTIMATED: orb size (3 yd sphere), at most 8 crystals carried (4 per pylon per player comments), rift respawn 120 s.
--   No damage from an orb without the sieve (comments say they hurt; no client spell for it).
-- Safe to run again: every row is replaced by key. Creature guids 48187000-48187015.

-- Quest
DELETE FROM `quest_template` WHERE `ID`=96018;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96018,2,16651,0,93016,5,1.0,0,1.0,0,271882,40894464,8192,0,0,18446744073709551615,'Powering the Pylons','Acquire the Mana Sieve from within the temple in Shen''dralas and use it to collect Ancient Mana Crystals. Once you have acquired enough mana, empower the pylons and return to Mordent Evenshade.','You may have seen the floating sparks of mana scattered throughout Shen''dralas. This is a new phenomenon, likely the result of the damage the pylons have endured.\r\n\r\nWe need this mana back in a semicrystallized form. We can accomplish this by using the Mana Sieve found within the temple. Borrow the sieve and collect any floating mana orbs you find.\r\n\r\nThe temple''s denizens will not appreciate their precious artifact being borrowed without their consent, but they will understand in time.','','',71309);
DELETE FROM `quest_objectives` WHERE `QuestID`=96018;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471808,96018,1,0,2,255662,1,0,1,NULL,71309),(471842,96018,0,1,0,263435,1,0,1,'Western pylon repaired',71309),(471843,96018,0,2,1,263436,1,0,1,'Eastern pylon repaired',71309),(471848,96018,1,3,3,271882,1,0,1,NULL,71309);
DELETE FROM `quest_template_addon` WHERE `ID`=96018;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96018,0,0,96010,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96018;
DELETE FROM `quest_classic_level` WHERE `ID`=96018;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96018,43,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96018;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96018,2,43);
DELETE FROM `quest_offer_reward` WHERE `ID`=96018;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96018,0,0,0,0,0,0,0,0,'I see you have successfully repaired the pylons--how could I not notice?\r\n\r\n<Mordent gestures up and toward the skies, his gaze briefly followed in that direction as well. As his attention returns to you, he lofts his brow as he takes note of your seemingly lesser levels of enthusiasm.>',71309);
DELETE FROM `quest_request_items` WHERE `ID`=96018;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96018,0,0,0,0,'It is good to see you again, $N.',71309);
DELETE FROM `creature_queststarter` WHERE `quest`=96018;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96018;
DELETE FROM `creature_questender` WHERE `quest`=96018;
DELETE FROM `gameobject_questender` WHERE `quest`=96018;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253471,96018,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253471,96018,0);

-- Unstable Mana Rift: passive, not a fighter; its script keeps the orb aura up and ends the rift with it
UPDATE `creature_template` SET `ScriptName`='classic_npc_forever_unstable_mana_rift' WHERE `entry`=264149;
DELETE FROM `creature` WHERE `guid` BETWEEN 48187000 AND 48187015;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48187000,264149,1,0,0,'0',0,0,0,-1,0,0,-2527.3,1256.2,116.1,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187001,264149,1,0,0,'0',0,0,0,-1,0,0,-2613.4,1254.2,95.4,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187002,264149,1,0,0,'0',0,0,0,-1,0,0,-2539.6,1246.0,116.1,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187003,264149,1,0,0,'0',0,0,0,-1,0,0,-2627.1,1246.0,92.8,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187004,264149,1,0,0,'0',0,0,0,-1,0,0,-2706.3,1151.7,81.0,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187005,264149,1,0,0,'0',0,0,0,-1,0,0,-2722.7,1147.6,81.0,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187006,264149,1,0,0,'0',0,0,0,-1,0,0,-2423.9,1095.7,130.5,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187007,264149,1,0,0,'0',0,0,0,-1,0,0,-2433.0,1090.2,128.6,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187008,264149,1,0,0,'0',0,0,0,-1,0,0,-2640.8,1094.3,98.8,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187009,264149,1,0,0,'0',0,0,0,-1,0,0,-2653.1,1092.2,98.8,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187010,264149,1,0,0,'0',0,0,0,-1,0,0,-2487.7,1028.7,135.4,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187011,264149,1,0,0,'0',0,0,0,-1,0,0,-2399.3,990.4,155.6,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187012,264149,1,0,0,'0',0,0,0,-1,0,0,-2804.7,983.6,124.3,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187013,264149,1,0,0,'0',0,0,0,-1,0,0,-2602.5,926.2,104.6,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187014,264149,1,0,0,'0',0,0,0,-1,0,0,-2605.2,913.9,104.6,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48187015,264149,1,0,0,'0',0,0,0,-1,0,0,-2977.0,848.3,112.2,0,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);

-- The mana orb: area trigger 39986 of spell 1291647 (server side table; the client draws it from the spell's visual)
DELETE FROM `areatrigger_template` WHERE `Id`=39986 AND `IsCustom`=1;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `ActionSetId`, `ActionSetFlags`, `VerifiedBuild`) VALUES (39986, 1, 0, 0, 0, 0);
DELETE FROM `areatrigger_create_properties` WHERE `Id`=39986 AND `IsCustom`=0;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Flags`, `MoveCurveId`,
`ScaleCurveId`, `MorphCurveId`, `FacingCurveId`, `AnimId`, `AnimKitId`, `DecalPropertiesId`, `SpellForVisuals`, `PositionalSoundKitId`,
`TimeToTargetScale`, `Speed`, `SpeedIsTime`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`,
`ShapeData5`, `ShapeData6`, `ShapeData7`, `Roll`, `Pitch`, `Yaw`, `TargetRoll`, `TargetPitch`, `TargetYaw`, `ScriptName`,
`VerifiedBuild`) VALUES
(39986, 0, 39986, 1, 0, 0, 0, 0, 0, -1, -1, 0, NULL, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'classic_at_forever_unstable_mana_orb', 0);
