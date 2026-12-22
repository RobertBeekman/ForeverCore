-- WoW Forever: talk options live NPCs have that ours lacked, and the quest one of them belongs to.
-- 1) Parqual Fintallas 4488 (Test of Lore 6628): live offers four answers; the fourth, "Kil'jaeden is my answer." (live
--    option 98410), was missing. It is a wrong answer, so it runs the same script as the other wrong answers.
-- 2) Master Mycologist Shurome 259585 (Felwood) is an alchemy trainer on live: "I would like to gain alchemy knowledge from
--    you." -> "You want me to teach you alchemy techniques? Do I look like a man with time to spare?" -> "Yes, actually."
--    opens the trainer (live list = trainer 1001386, all 39 spells the same), "My apologies, I will leave you to it." closes.
-- 3) Windshaper Boro 251374: "I've misplaced my Earth Sapta. May I have another?" (live option 139262) gives a new Earth
--    Sapta 6635 while Call of Earth 92467 is in the quest log and the bags hold none.
-- 4) 95432 Rise Up! (Crag'rog 260993, Horde, Twilight's Shroud) was missing: talk to Ogre Miners 260995 ("Clugfist says to
--    join him in Bolder'ok.", live option 138957) to recruit five (credit 260417). Follows 95431 Rumblings of Discontent,
--    which Crag'rog takes in (order INFERRED), and leads to 95433 like live. A recruited miner leaves and comes back
--    30 s later (INFERRED: live does not show what a recruited miner does), so each talk recruits one miner.
-- Quest record, texts, talk options, talk texts (broadcast texts 308627/308631/310314), trainer list and where players
-- recruited the miners: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS,
-- npcs, trainers, turn_ins, objectives. Changed: picked and converted to our tables.
-- Ids: gossip menus and npc_text 90259585/90259586/90260995. Safe to run again.

-- 1) Parqual Fintallas: fourth answer
DELETE FROM `gossip_menu_option` WHERE `MenuID`=4764 AND `OptionID`=3;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(4764,98410,3,0,'Kil''jaeden is my answer.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,70888);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=4764 AND `SourceEntry`=3;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,4764,3,0,0,47,0,6628,10,0,0,0,0,'','Parqual Fintallas - Kil''jaeden answer while Test of Lore 6628 is in the log');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4488 AND `source_type`=0 AND `id` IN (6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4488,0,6,7,62,0,100,0,4764,3,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Parqual Fintallas - Kil''jaeden answer - Close gossip'),
(4488,0,7,0,61,0,100,0,0,0,0,0,0,80,950000312,2,0,0,0,0,1,0,0,0,0,0,0,0,'Parqual Fintallas - Kil''jaeden answer - Wrong answer script');

-- 2) Master Mycologist Shurome: alchemy trainer
UPDATE `creature_template` SET `npcflag`=`npcflag`|1|16, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=259585;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=259585;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (259585,90259585,0);
DELETE FROM `npc_text` WHERE `ID` IN (90259585,90259586);
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES
(90259585,1,308627,71139),
(90259586,1,308631,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (90259585,90259586);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(90259585,90259585,71139),
(90259586,90259586,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (90259585,90259586);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90259585,138462,0,0,'I would like to gain alchemy knowledge from you.',0,0,0,90259586,0,NULL,0,0,'',0,NULL,NULL,71139),
(90259586,138461,0,3,'Yes, actually.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139),
(90259586,138460,1,0,'My apologies, I will leave you to it.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);
DELETE FROM `creature_trainer` WHERE `CreatureID`=259585;
INSERT INTO `creature_trainer` (`CreatureID`,`TrainerID`,`MenuID`,`OptionID`) VALUES (259585,1001386,90259586,0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=259585 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259585,0,0,0,62,0,100,0,90259586,1,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Master Mycologist Shurome - My apologies - Close gossip');

-- 3) Windshaper Boro: replacement Earth Sapta
DELETE FROM `gossip_menu_option` WHERE `MenuID`=41125 AND `OptionID`=1;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(41125,139262,1,0,'I''ve misplaced my Earth Sapta. May I have another?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,70888);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=41125 AND `SourceEntry`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,41125,1,0,0,9,0,92467,0,0,0,0,0,'','Windshaper Boro - Earth Sapta option while Call of Earth 92467 is in the log'),
(15,41125,1,0,0,2,0,6635,1,0,1,0,0,'','Windshaper Boro - Earth Sapta option only without an Earth Sapta');
DELETE FROM `smart_scripts` WHERE `entryorguid`=251374 AND `source_type`=0 AND `id` IN (1,2);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(251374,0,1,2,62,0,100,0,41125,1,0,0,0,56,6635,1,0,0,0,0,7,0,0,0,0,0,0,0,'Windshaper Boro - Earth Sapta option - Give Earth Sapta'),
(251374,0,2,0,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Windshaper Boro - Earth Sapta option - Close gossip');

-- 4) Rise Up! (level 43, min 36, live build 71346)
DELETE FROM `quest_template` WHERE `ID`=95432;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95432,2,16591,0,95433,3,1.0,0,1.0,0,0,36700168,16384,0,0,12261800583900083122,2782,5,7,'Rise Up!','Recruit $1oa Ogre Miners.','When Crag''rog hear $r-ling free ogres, Crag''og want free ogres too.

With tiny $c here, we smash Twilight together. Break them bones. Make them scream. Free ogres! Then be home in time for stew.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=95432;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(470581,95432,0,0,0,260417,5,0,1,'Ogre Miners recruited',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=95432;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95432,0,0,95431,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95432;
DELETE FROM `quest_classic_level` WHERE `ID`=95432;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95432,43,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95432;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95432,2,43);
DELETE FROM `quest_offer_reward` WHERE `ID`=95432;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(95432,0,0,0,0,0,0,0,0,'We free many ogres. This good. We kill weak, coward ogres. That better.

Only one coward ogre left.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=95432;
DELETE FROM `creature_queststarter` WHERE `quest`=95432;
DELETE FROM `creature_questender` WHERE `quest`=95432;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95432;
DELETE FROM `gameobject_questender` WHERE `quest`=95432;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260993,95432,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260993,95432,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=260993;
-- Ogre Miner: live talk text and the recruit option
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=260995;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=260995;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (260995,90260995,0);
DELETE FROM `npc_text` WHERE `ID`=90260995;
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES (90260995,1,310314,71037);
DELETE FROM `gossip_menu` WHERE `MenuID`=90260995;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (90260995,90260995,71037);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90260995;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90260995,138957,0,0,'Clugfist says to join him in Bolder''ok.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71037);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=90260995;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,90260995,0,0,0,9,0,95432,0,0,0,0,0,'','Ogre Miner - recruit option while Rise Up! 95432 is in the log');
DELETE FROM `smart_scripts` WHERE `entryorguid`=260995 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260995,0,0,1,62,0,100,0,90260995,0,0,0,0,33,260417,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ogre Miner - Recruit option - Quest Credit Ogre Miners recruited (95432)'),
(260995,0,1,2,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ogre Miner - Recruit option - Close gossip'),
(260995,0,2,0,61,0,100,0,0,0,0,0,0,41,2000,30,0,0,0,0,1,0,0,0,0,0,0,0,'Ogre Miner - Recruit option - Leave, back in 30 s (INFERRED)');
