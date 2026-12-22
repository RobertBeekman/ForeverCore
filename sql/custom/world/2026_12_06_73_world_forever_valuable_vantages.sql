-- Valuable Vantages (98095), row 587: Deathstalker Masoj (270438) never offered it after Scout Support (98094), because
-- the quest was not in our world (held in lvlq-1203-HELD for the vial credit).
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
--   (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf, build 1.60.1.71139
--   quests: title, story, objective line, level 25 / min 19, races, flags, objectives 476860-476862 with their credit NPCs,
--   provided item Apothecary Vials 279395, choice rewards 281293/281294. Changed: converted to our tables.
-- Vial mechanics from the 71139 client: item 279395 casts Place Vial 1306700 (RequiresSpellFocus 2324; effect 0 summons the
--   Vial object 670473, effect 1 is a dummy on nearby creatures by entry). Our world had no focus 2324 object, no target
--   condition and nothing that gives the credit:
--   * invisible spell focus objects (display 299, as our other placed foci 8380002/8380091-8380093) at the three spots,
--     radius 10 (INFERRED, the live focus objects are not in any data we have);
--   * effect 1 may only hit the three credit NPCs; each credit NPC gives its own kill credit when the vial hits it (SmartAI).
-- Spots (Wowhead Forever quest 98095 comments, 2026-10-02 and 10-09): Hillsbrad 42 30 (west, = the live-sniffed credit
--   270575 at -274.5 -296.6), 71.6 30.0 (north, credit 270574 already there) and 74.2 73.5 (south, hills by Dun Garok).
--   Credit 270573 (southern) was placed on the western spot by 2026_11_25_20; it moves to 74.2 73.5 = -1168.0 -1307.7, height
--   from the mining node spawned there (30100208, -1171.69 -1305.33 86.21).
-- Credit NPCs 270573/270574 take the live-sniffed 270575's faction 7 and unit flags 768 (they came in hostile and attackable).
-- Not set: the giver's progress and reward lines (no source yet), the reward spell (the generator left RewardSpell 0 too).
-- Safe to run again.

DELETE FROM `quest_template` WHERE `ID`=98095;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(98095,2,267,0,0,5,1.0,0,1.0,0,279395,2097152,0,0,0,12261800583900083122,281293,1,281294,1,81,6,0,'Valuable Vantages','Deathstalker Masoj needs you to place the three Apothecary Vials on peaks around Hillsbrad Foothills and return to him.','Our high command inserts strategic troops using bat riders. Key points around the foothills have lost their signaling beacons.$B$BTake these vials. Uncork them in three locations: the hills bordering Dun Garok, the plateau overlooking Dunholde Keep, and the last on the ridge of the Headland above the town of Hillsbrad. The vapors that emanate will be like a potent tuning rod to the senses of the bat, drawing them to the desired drop-off points once more.$B$BLook for crushed empty vials and renew our marks.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98095;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(476860,98095,0,0,0,270575,1,0,1,'Western vial placed',71139),
(476861,98095,0,1,1,270574,1,0,1,'Northern vial placed',71139),
(476862,98095,0,2,2,270573,1,0,1,'Southern vial placed',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=98095;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (98095,0,0,98094);
DELETE FROM `quest_classic_level` WHERE `ID`=98095;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98095,25,19,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98095;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98095,2,25);
DELETE FROM `creature_queststarter` WHERE `quest`=98095;
DELETE FROM `creature_questender` WHERE `quest`=98095;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (270438,98095,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (270438,98095,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=270438;

-- Credit NPCs: like the sniffed 270575, and each one credits itself when Place Vial hits it.
UPDATE `creature_template` SET `faction`=7, `unit_flags`=768, `AIName`='SmartAI' WHERE `entry` IN (270573,270574,270575);
UPDATE `creature` SET `position_x`=-1168.0, `position_y`=-1307.7, `position_z`=86.21 WHERE `guid`=920017003 AND `id`=270573;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (270573,270574,270575) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(270575,0,0,0,8,0,100,0,1306700,0,0,0,33,270575,0,7,'Credit (western vial) - On Place Vial hit - Kill credit to the player'),
(270574,0,0,0,8,0,100,0,1306700,0,0,0,33,270574,0,7,'Credit (northern vial) - On Place Vial hit - Kill credit to the player'),
(270573,0,0,0,8,0,100,0,1306700,0,0,0,33,270573,0,7,'Credit (southern vial) - On Place Vial hit - Kill credit to the player');

-- Place Vial effect 1 (mask 2) hits only the three credit NPCs.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1306700;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(13,2,1306700,0,0,31,0,3,270575,0,0,'Place Vial hits the western vial credit'),
(13,2,1306700,0,1,31,0,3,270574,0,0,'Place Vial hits the northern vial credit'),
(13,2,1306700,0,2,31,0,3,270573,0,0,'Place Vial hits the southern vial credit');

-- Spell focus 2324 at the three spots (invisible).
DELETE FROM `gameobject_template` WHERE `entry`=8380094;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`Data0`,`Data1`) VALUES
(8380094,8,299,'Valuable Vantages vial spot (spell focus)',2324,10);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 838009400 AND 838009402;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(838009400,8380094,0,'0',-274.5052,-296.5677,170.4346,0,0,0,0,1,300,255,1),  -- west, on credit 270575 (sniff guid 21200399)
(838009401,8380094,0,'0',-248.11,-1221.97,118.73,0,0,0,0,1,300,255,1),        -- north, on credit 270574 (guid 920017004)
(838009402,8380094,0,'0',-1168.0,-1307.7,86.21,0,0,0,0,1,300,255,1);          -- south, on credit 270573 (guid 920017003)
