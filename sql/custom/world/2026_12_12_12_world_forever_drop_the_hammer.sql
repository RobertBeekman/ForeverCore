-- WoW Forever: Drop the Hammer (94926, Riverglades, level 45). Live players accepted it from Komuk's Maul (266889) and turned it
-- in at Demar Brant (257558) in Farholde Keep (EG Link texts/turn_ins, 1.60.1.71139). The client's ItemSparse already makes
-- 266889 start 94926 and Komuk (259056) already drops the maul (90.62%, 2026_11_24_95), but the quest itself was never added:
-- 2026_11_11_74 held it because the maul had no drop and the turn-in was unknown. Now looting the maul offers nothing.
-- Quest as live (EG Link quests.enUS): level 45, min level 38, sort 16591, info 1, flags 36700416, race mask 55155555b1354c4d,
-- one item objective (id 469341, storage index 1, as live), reward item 275036, Farholde (2826) reputation tier 6, xp
-- difficulty 6. Level rows like its Farholde neighbours (94890, 94927). Live sent no request/reward texts for it: none added.
-- Safe to run again.
DELETE FROM `quest_template` WHERE `ID`=94926;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyMultiplier`,
  `RewardArtifactXPMultiplier`,`Flags`,`RewardItem1`,`RewardAmount1`,`RewardFactionID1`,`RewardFactionValue1`,`AllowableRaces`,`LogTitle`,
  `LogDescription`,`QuestDescription`,`VerifiedBuild`) VALUES
(94926,2,16591,1,6,1,1,1,36700416,275036,1,2826,6,6130900294268439629,'Drop the Hammer',
 'Take Komuk''s Maul to Farholde Keep as proof of the ogre''s demise.',
 'Like most ogre weaponry, this hammer is large, unwieldy, and well-worn. A creature of any other race could hardly swing it at all.$B$BTo you, it is of little more use than a trophy, but perhaps someone at Farholde would appreciate knowing of Komuk''s demise.',
 71139);
DELETE FROM `quest_template_addon` WHERE `ID`=94926;
INSERT INTO `quest_template_addon` (`ID`) VALUES (94926);
DELETE FROM `quest_classic_level` WHERE `ID`=94926;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94926,45,38,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94926;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94926,2,45);
DELETE FROM `quest_objectives` WHERE `ID`=469341 OR `QuestID`=94926;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Visible`,`VerifiedBuild`) VALUES
(469341,94926,1,0,1,266889,1,1,71139);
DELETE FROM `creature_questender` WHERE `quest`=94926;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257558,94926,71139);
