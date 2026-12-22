-- Levelling quests kit 9 (6 Dec 2026): Mount Hyjal quests missing on the realm.
-- Sources: EG Link quests 1.60.1.71309 (texts, objectives, rewards, races), Wowhead Forever (givers, enders, series, completion text).
-- Safe to run again: every row is deleted by key first.

-- 96003 Drawing Down the Malevolent: Elaena Moonwhisper gives and takes it, after Siphoned Ephemeral Essence 92960 (Wowhead Forever series). The Eye of Endless Influence 271879 (start item) casts Power Sap 1289714 on Bethra'zel 263394 / Mazzogore 252457; on live only the sapped (Feeble/Weak) demons give credit (Wowhead Forever comments), so the elites turn into 263427 / 263426 when the spell hits them (SmartAI below) instead of carrying them as kill credit
DELETE FROM `quest_template` WHERE `ID`=96003;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96003,2,616,0,0,5,1.0,0,1.0,0,0,271879,36700160,18446744073709551615,275630,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Drawing Down the Malevolent','Use the Eye of Endless Influence on Bethra''zel and Mazzogore to siphon their power, then deliver the killing blow.','As suspected, the vessels fused into something new--something powerful.\n\nI suppose if the vessels capture stored energy, there must be a way to use that power to our advantage. Fel artifacts are rarely safe or easy to come by, but we might as well do something with it, hmm?\n\nTime for a field test.\n\nTake the crystal and use it against Bethra''zel and Mazzogore--two of their most powerful demons. Their presence alone has ensured the camp is well protected. Let''s see if we can change that.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96003;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471800,96003,0,0,0,263427,1,0,1,'Bethra''zel slain',71139),(471805,96003,0,1,1,263426,1,0,1,'Mazzogore slain',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96003;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (96003,0,0,92960,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96003;
DELETE FROM `quest_classic_level` WHERE `ID`=96003;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96003,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96003;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96003,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=96003;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96003;
DELETE FROM `creature_questender` WHERE `quest`=96003;
DELETE FROM `gameobject_questender` WHERE `quest`=96003;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96003,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96003,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (263406);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=96003;

-- 95248 To the Summit of Eternity: Horde: Zet'gan gives it, Thisalee Crow at the Summit of Eternity takes it (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=95248;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95248,2,616,0,0,1,1.0,0,1.0,0,0,0,36700168,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'To the Summit of Eternity','Travel to the Summit of Eternity and speak with the druids about the survivor village.','You cut down so many of da Scourge dat we finally have a little safety. For dat, we be thankful.\n\nOne more thing. We know dat there are druids at da summit. Dey protect da great tree and da well.\n\nHow come dey never helped us?\n\nWe been here five years! Why did dey never even send a message to anyone about us? Let someone know dat we still here, we still alive!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95248;
DELETE FROM `quest_template_addon` WHERE `ID`=95248;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (95248,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95248;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95248,900,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95248;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95248,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95248;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95248,2,59);
DELETE FROM `creature_queststarter` WHERE `quest`=95248;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95248;
DELETE FROM `creature_questender` WHERE `quest`=95248;
DELETE FROM `gameobject_questender` WHERE `quest`=95248;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,95248,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,95248,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244511,254915);

-- 91688 To the Summit of Eternity: Alliance: Sefira Everbright gives it, Thisalee Crow takes it (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=91688;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91688,2,616,0,0,1,1.0,0,1.0,0,0,0,36700168,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'To the Summit of Eternity','Travel to the Summit of Eternity and speak with the druids about the survivor village.','You''ve managed to cut a swath through the undead that have kept us trapped here for so many years, and for that we can never repay you.\n\nI have one more favor to ask, on behalf of us all. We know that there are druids at the summit. They protect Nordrassil and the Well of Eternity.\n\nWhy did they never come help us to escape?\n\nFor five years we have been trapped here. At last we have a glimmer of hope... but why didn''t the druids come for us?\n\nLet someone know that we''re still alive!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=91688;
DELETE FROM `quest_template_addon` WHERE `ID`=91688;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (91688,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=91688;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91688,900,0);
DELETE FROM `quest_classic_level` WHERE `ID`=91688;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91688,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91688;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91688,2,59);
DELETE FROM `creature_queststarter` WHERE `quest`=91688;
DELETE FROM `gameobject_queststarter` WHERE `quest`=91688;
DELETE FROM `creature_questender` WHERE `quest`=91688;
DELETE FROM `gameobject_questender` WHERE `quest`=91688;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,91688,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,91688,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517,254915);

-- Completion texts (Wowhead Forever).
DELETE FROM `quest_offer_reward` WHERE `ID`=96003;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96003,0,0,0,0,0,0,0,0,'Astonishing. I''ll share our findings with the others. Perhaps now is our time to reclaim the area once and for all.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=95248;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95248,0,0,0,0,0,0,0,0,'Yeah, we know about the survivors in the village.\n\nFandral gave us specific instructions not to interact with them.\n\nNo, I don''t know why. Fandral says a lot of things that I don''t agree with. Not that I always follow rules... sometimes I''ve dropped off a little food just outside the village when nobody''s looking.\n\nBut he won''t let us help them off the mountain. Doesn''t want them "interfering" with things up here. I guess he has other plans.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=91688;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (91688,0,0,0,0,0,0,0,0,'Yeah, we know about the survivors in the village.\n\nFandral gave us specific instructions not to interact with them.\n\nNo, I don''t know why. Fandral says a lot of things that I don''t agree with. Not that I always follow rules... sometimes I''ve dropped off a little food just outside the village when nobody''s looking.\n\nBut he won''t let us help them off the mountain. Doesn''t want them "interfering" with things up here. I guess he has other plans.',0);

-- Eye of Endless Influence: Power Sap 1289714 (client SpellEffect: dummy + dummy aura) saps the two demon elites. On live the
-- sapped demon has about the HP of the camp's normal mobs and only the sapped one counts (Wowhead Forever comments), so the
-- elite becomes its Feeble/Weak entry (UPDATE_TEMPLATE, level kept) when the spell hits it. Id 10 leaves Everlake's cast rows alone.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (263394,252457) AND `source_type`=0 AND `id`=10;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(263394,0,10,0,'',8,0,100,0,1289714,0,0,0,0,'',36,263427,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Bethra''zel - On Power Sap hit - Become Bethra''zel the Feeble'),
(252457,0,10,0,'',8,0,100,0,1289714,0,0,0,0,'',36,263426,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Mazzogore - On Power Sap hit - Become Mazzogore the Weak');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (263394,252457) AND IFNULL(`AIName`,'')='' AND IFNULL(`ScriptName`,'')='';
-- Full-power kills no longer count (Everlake 2026_11_27_20 gave the elites the weak ones as KillCredit1, marked INFERRED).
UPDATE `creature_template` SET `KillCredit1`=0 WHERE `entry`=263394 AND `KillCredit1`=263427;
UPDATE `creature_template` SET `KillCredit1`=0 WHERE `entry`=252457 AND `KillCredit1`=263426;
