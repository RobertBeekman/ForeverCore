-- Live Forever quests our world did not have (upstream check 2026-12-10, new-quests-1210.tsv), kit 12: the two whose giver, turn-in
-- and items exist in our world. Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, build 1.60.1.71309.
-- Changed: picked and converted to our tables. Givers, turn-ins, texts and drop rates: Wowhead WoW Forever (read 2026-12-10).
-- Safe to run again: every row is replaced by key.

-- 98685 Libram of Binding: Lorekeeper Lydros 14368 in Dire Maul gives and takes it, like his other librams 7483-7485 (Wowhead Forever: the text is his; no giver pin yet, so INFERRED). The Libram of Binding 282712 drops in Dire Maul West at the Wowhead Forever rates below
DELETE FROM `quest_template` WHERE `ID`=98685;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98685,2,2557,81,0,2,2.0,0,1.0,0,0,0,264,18446744073709551615,282707,1,0,0,0,0,0,0,0,0,0,0,0,0,809,7,0,0,0,0,0,0,0,'Libram of Binding','Bring a Libram of Binding, 1 Pristine Black Diamond, 2 Large Brilliant Shards, and 1 Arcane Crystal to Lorekeeper Lydros in Dire Maul to receive an Arcanum of Binding.','This Libram is unlike the others. A most unique piece. It will not provide greater ability to dispatch one''s foes, nor survive their assault. No, this is used to allow the binding of certain beings. I don''t believe Master ever did successfully find a vessel for it.\n\nI will require a pristine black diamond, large brilliant shards, and an arcane crystal in order to fashion this.\n\nYou''ll likely find it where the binding ritual itself took place. The Master thought it would be of use.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98685;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (478361,98685,1,0,4,282712,1,0,1,NULL,71139),(478362,98685,1,1,5,18335,1,0,1,NULL,71139),(478363,98685,1,2,6,14344,2,0,1,NULL,71139),(478364,98685,1,3,7,12363,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=98685;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (98685,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98685;
DELETE FROM `quest_classic_level` WHERE `ID`=98685;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98685,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98685;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98685,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98685;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98685;
DELETE FROM `creature_questender` WHERE `quest`=98685;
DELETE FROM `gameobject_questender` WHERE `quest`=98685;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (14368,98685,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (14368,98685,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (14368);
DELETE FROM `creature_loot_template` WHERE `Item`=282712 AND `Entry` IN (11480,11483,11484,11496,14399,14400);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(11480,0,282712,14.8,0,1,0,1,1,'Libram of Binding - Wowhead Forever 456/3087'),
(11483,0,282712,12.8,0,1,0,1,1,'Libram of Binding - Wowhead Forever 654/5097'),
(11484,0,282712,16.8,0,1,0,1,1,'Libram of Binding - Wowhead Forever 26/155'),
(11496,0,282712,2.9,0,1,0,1,1,'Libram of Binding - Wowhead Forever 31/1067'),
(14399,0,282712,13.0,0,1,0,1,1,'Libram of Binding - Wowhead Forever 86/661'),
(14400,0,282712,31.7,0,1,0,1,1,'Libram of Binding - Wowhead Forever 218/687');

-- 96916 Field of Honor: Week 5 (level 60). Wizzik Dustfizz 267525 gives and takes it, like Weeks 1-4 (2026_11_21_91, 2026_12_01_90).
--   Objective: criteria tree 229470 "Kill 25 players in Arathi Basin" (client data). Rewards: 300 honor (1792), 75000 of 3468.
--   The Everlake file 2026_12_03_30 only adds it when its rows are all free, which they were not on dev; this replaces it by key.
DELETE FROM `quest_template` WHERE `ID`=96916;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionCapIn1`,`RewardFactionCapIn2`,`RewardFactionCapIn3`,`RewardFactionCapIn4`,`RewardFactionCapIn5`,`RewardCurrencyID1`,`RewardCurrencyQty1`,`RewardCurrencyID2`,`RewardCurrencyQty2`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`Expansion`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96916,2,3358,0,0,0,1.0,0,1.0,0,0,36700160,0,0,0,18446744073709551615,7,7,7,7,7,1792,300,3468,75000,890,878,-2,'Field of Honor: Week 5','Kill 25 players of the enemy faction in Arathi Basin.','Different scenery, same wetwork. Let''s test your, uh... consistency.','','',71309);
DELETE FROM `quest_objectives` WHERE `QuestID`=96916;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475014,96916,14,0,0,229470,1,32,1,'Kill 25 players in Arathi Basin',71309);
DELETE FROM `quest_template_addon` WHERE `ID`=96916;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (96916,0,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96916;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96916,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96916;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96916,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=96916;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES
(96916,0,0,0,0,'How''d it go? Did you drive your enemies before you? Hear the lamentations of their women? All that jazz?',71309);
DELETE FROM `quest_offer_reward` WHERE `ID`=96916;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(96916,0,0,0,0,0,0,0,0,'Alright pal, don''t get too proud of yourself. You''ve still only seen the easy stuff until now. The next challenge I have will send you somewhere new, so rest up!',71309);
DELETE FROM `creature_queststarter` WHERE `quest`=96916;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267525,96916,71309);
DELETE FROM `creature_questender` WHERE `quest`=96916;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267525,96916,71309);
