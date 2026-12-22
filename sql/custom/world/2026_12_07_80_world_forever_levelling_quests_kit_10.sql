-- Levelling quests kit 10 (7 Dec 2026): quests Karrz's 7 Dec live capture queried that the realm lacks.
-- The Burning Beast 81900 (Weathered Etching in Searing Gorge) and the start of the Horde paladin charger chain
-- (A Worthy Endeavor 97174, Due Sacrifice 97175, Acts of Mercy 97177, Exorcising Terrordale 97176, Ott of Tarren Mill 97178).
-- Sources: EG Link quests + object_details 1.60.1.71309/71139, Wowhead Forever (givers, enders, series, texts, map point).
-- Safe to run again: every row is deleted by key first.

-- 81900 The Burning Beast: Weathered Etching 441061 (new object, back of the Searing Gorge elite cave, Wowhead Forever map 14.5 36.4) gives it, Bloodmage Lynnore 7506 takes it and offers Chains That Bind 81917 (Wowhead Forever series)
DELETE FROM `quest_template` WHERE `ID`=81900;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (81900,2,3,0,81917,3,1.0,0,1.0,0,0,0,35651592,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Burning Beast','Find an expert on the beasts of the Blasted Lands.','<The carving before you depicts a two-headed beast emerging from the Dark Portal. Fel-fire spews forth from its mouths. A plaque beneath the image reads: "Calefactus the Unleashed". \n\nIntuition tells you the Twilight cultists may have plans to harness this creature''s destructive power for their own aims.\n\nYou reason that the next step in your hunt is towards the Blasted Lands. Someone there may know more of this hellish beast.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=81900;
DELETE FROM `quest_template_addon` WHERE `ID`=81900;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (81900,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=81900;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (81900,4000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=81900;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (81900,54,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=81900;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (81900,2,54);
DELETE FROM `creature_queststarter` WHERE `quest`=81900;
DELETE FROM `gameobject_queststarter` WHERE `quest`=81900;
DELETE FROM `creature_questender` WHERE `quest`=81900;
DELETE FROM `gameobject_questender` WHERE `quest`=81900;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (441061,81900,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7506,81900,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7506);

-- 97174 A Worthy Endeavor: Horde paladin charger chain start (the Alliance 7638 counterpart): Alodan the Hopeful, Breton Samuels or Garen Largo give it, Danitha Morr takes it (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=97174;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97174,2,-141,0,97175,1,1.0,0,1.0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,68,1,0,0,0,0,0,0,0,'A Worthy Endeavor','Speak with Danitha Morr at Bandarion Keep in Tirisfal Glades.','The time has come, $n. As in life, paladins of the Forsaken are not complete until they are able to form a bond with a charger. This is no ordinary steed, this is a powerful spirit of retribution. $B$BSpeak with Danitha Morr at Bandarion Keep to learn more. She will guide you on what to do next. The road before you will be difficult, but as our orc allies like to say--blood and thunder $G brother : sister;!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97174;
DELETE FROM `quest_template_addon` WHERE `ID`=97174;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97174,0,2,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97174;
DELETE FROM `quest_classic_level` WHERE `ID`=97174;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97174,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97174;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97174,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97174;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97174;
DELETE FROM `creature_questender` WHERE `quest`=97174;
DELETE FROM `gameobject_questender` WHERE `quest`=97174;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (246344,97174,0),(246349,97174,0),(260093,97174,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97174,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (246344,246349,246378,260093);

-- 97175 Due Sacrifice: Danitha Morr gives it, Zayus in Orgrimmar takes the 150 gold donation (objective type 8) and offers Acts of Mercy with the censer (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=97175;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97175,2,-141,0,97177,1,1.0,0,1.0,0,0,0,256,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,530,6,0,0,0,0,0,0,0,'Due Sacrifice','Travel to Orgrimmar and get High Priest Zayus''s Exorcism Censer. You will need to make a donation of 150 gold in order to secure it.','No worthy endeavor is completed without some sacrifice, and this first task requires just that.\n\nYou must acquire High Priest Zayus''s exorcism censer for your task. Even though its use will be for good reason, due compensation must be given for it.\n\nProceed to Orgrimmar and speak with the High Priest Zayus there. Zayus will seek a..."donation" for the loss of his censer. It will be a small price to pay when all is said and done.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97175;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475286,97175,8,0,0,0,1500000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97175;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97175,0,2,97174,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97175;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97175,-1500000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97175;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97175,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97175;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97175,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97175;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97175;
DELETE FROM `creature_questender` WHERE `quest`=97175;
DELETE FROM `gameobject_questender` WHERE `quest`=97175;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97175,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (5994,97175,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5994,246378);

-- 97177 Acts of Mercy: Zayus gives it with the Exorcism Censer 276614 (start item), Danitha Morr takes it (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=97177;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97177,2,-141,0,97176,1,1.0,0,1.0,0,0,276614,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,68,3,0,0,0,0,0,0,0,'Acts of Mercy','Return the Exorcism Censer to Danitha Morr at Bandarion Keep in Tirisfal Glades.','With the blessings of the loa, take the censer. I be usin'' it more than once to exorcise bad voodoo spirits, and it should serve ya well for the trials what be comin''.\n\nYou best be headin'' back to Danitha now, $n. Ya quest continues with her.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97177;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475292,97177,1,0,0,276614,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97177;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97177,0,2,97175,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97177;
DELETE FROM `quest_classic_level` WHERE `ID`=97177;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97177,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97177;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97177,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97177;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97177;
DELETE FROM `creature_questender` WHERE `quest`=97177;
DELETE FROM `gameobject_questender` WHERE `quest`=97177;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (5994,97177,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97177,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (5994,246378);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=97177;

-- 97176 Exorcising Terrordale: Danitha Morr gives and takes it; the Exorcism Censer 18752 (start item) casts Exorcise Spirits 23208 at the spell focus circles in Terrordale (same item, spirits 14564 and focus as the Alliance 7640). Next: An Offering of Vengeance 97182 comes after Ott's Finest Work 97180 as on the realm already
DELETE FROM `quest_template` WHERE `ID`=97176;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97176,2,-141,0,0,5,1.0,0,1.0,0,0,18752,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,68,5,0,0,0,0,0,0,0,'Exorcising Terrordale','Use the Exorcism Censer to drive out the tormented spirits in Terrordale. When you have destroyed 25 Terrordale Spirits, return to Danitha Morr at Bandarion Keep in Tirisfal Glades.','I have added some dirt from the tainted ground of Terrordale in the Eastern Plaguelands to the censer. Go there and use this censer to find areas with the greatest signs of corruption. You''ll know these areas by the green necrotic auras that rise up from the ground at the location where tormented souls congregate.\n\nUse the censer to reveal these spirits. Free them from their torment. When you have put these souls to rest, return and we will discuss the next steps.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97176;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475289,97176,0,0,0,14564,25,0,1,NULL,71139),(475290,97176,1,1,1,18752,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97176;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97176,0,2,97177,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97176;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97176,19800,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97176;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97176,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97176;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97176,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97176;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97176;
DELETE FROM `creature_questender` WHERE `quest`=97176;
DELETE FROM `gameobject_questender` WHERE `quest`=97176;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97176,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97176,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (246378);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=97176;

-- 97178 Ott of Tarren Mill: Danitha Morr sends the paladin to Ott 3539 in Tarren Mill, who offers Collection of Goods 97179 (Wowhead Forever series; the Alliance 7641 follows 7640 the same way)
DELETE FROM `quest_template` WHERE `ID`=97178;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97178,2,-141,0,97179,1,1.0,0,1.0,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Ott of Tarren Mill','Speak with Ott at the village of Tarren Mill in the Hillsbrad Foothills.','A paladin''s charger needs a proper barding or it is little more than a mindless beast. The barding used by your charger not only needs to be of the finest materials possible, but must also be suitable for attunement to the spirit realm.\n\nThere is a smith outside of Tarren Mill that has done great work for our paladins in the past. He is a modest and unassuming orc, but his work is superb and is well-suited to our needs. Seek him out and commission him for this task.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97178;
DELETE FROM `quest_template_addon` WHERE `ID`=97178;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97178,0,2,97176,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97178;
DELETE FROM `quest_classic_level` WHERE `ID`=97178;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97178,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97178;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97178,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97178;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97178;
DELETE FROM `creature_questender` WHERE `quest`=97178;
DELETE FROM `gameobject_questender` WHERE `quest`=97178;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (246378,97178,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3539,97178,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3539,246378);

-- Progress and completion texts (Wowhead Forever).
DELETE FROM `quest_request_items` WHERE `ID`=97175;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97175,0,0,0,0,'Greetin'' to ya, $c. Danitha be sendin'' word ya be lookin'' for one of me special exorcism censers. A small donation will be goin'' to good work here. There be no shortage of mouths to feed or clothes to mend, ya can be sure of that.',0);
DELETE FROM `quest_request_items` WHERE `ID`=97177;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97177,0,0,0,0,'Welcome back, $n. Have you acquired the exorcism censer?',0);
DELETE FROM `quest_request_items` WHERE `ID`=97176;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97176,0,0,0,0,'So you return, $n. Is your work done in Terrordale?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=81900;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (81900,0,0,0,0,0,0,0,0,'Tell me more of this beast, $r. Our interests may be aligned.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97174;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97174,0,0,0,0,0,0,0,0,'I am glad to see you, $n.\n\nYou''ve come far and accomplished much so far, but the road before you will be difficult all the same. You will face many trials, and these are not done as a learning exercise--for the companion you seek is in need of liberation from a great evil. Just as our bonds to the Lich King were once broken, so too you will be the force of retribution that breaks the bonds of this noble beast.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97175;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97175,0,0,0,0,0,0,0,0,'That''ll do nicely. Now let me make sure I''ve done good and prepared this censer for ya future needs...',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97177;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97177,0,0,0,0,0,0,0,0,'Yes, this will do. Sacrifice is ever a key component in what it takes to be a $c, whether you are among the living or Forsaken... but you already know that well.\n\nNow $n, this censer will act as your vessel to liberate the tortured spirits that once called Lordaeron their home. The ever-righteous paladins of the Silver Hand would call this judgement. To those of us who were forced to exist as thralls under death''s icy grip, we call it mercy.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97176;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97176,0,0,0,0,0,0,0,0,'Well done, $n. You bear a heavy burden, but know that you have freed these souls from their unending torment. \n\nYour next steps will call on both sacrifice and judgment again. I trust that you will do your duty.',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=97178;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97178,0,0,0,0,0,0,0,0,'<Ott grunts after you present your request to him.>\n\nI''m starting to become popular with you paladins for some reason. Yes, I will make the barding you need, but the cost of the materials will be high.\n\nYou paladins once again do me honor by seeking me out for this task, and you have my respect for that. I hope I can both live up to your expectations, and justify the expense.',0);

-- Weathered Etching 441061: questgiver object (EG Link object_details 71139: type 2, display 5, size 1, Data1 27276). Its Data10
-- is server-side PlayerCondition 121100, which is not in the client tables (wago.tools, wowf 71139): left 0 here.
DELETE FROM `gameobject_template` WHERE `entry`=441061;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(441061,2,5,'Weathered Etching','','','',1,0,27276,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71139);
-- One spawn at Wowhead Forever's map point 14.5 36.4 (uiMap 1427), turned into world X/Y with a fit of EG Link creature positions
-- in Searing Gorge (26 points, under 0.2 yd off); height from the cave floor next to it (Highlord Mastrogonde 8282 at 241.82,
-- object 4149 at 241.74). Guid from this thread's block 48178000-48178019.
DELETE FROM `gameobject` WHERE `guid`=48178003;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48178003,441061,0,51,0,'0',0,0,0,-1,-6641.4,-646.5,241.8,0,0,0,0,1,120,255,1,'',NULL,71139);
-- Chains That Bind 81917 follows The Burning Beast (Wowhead Forever series).
UPDATE `quest_template_addon` SET `PrevQuestID`=81900 WHERE `ID`=81917 AND `PrevQuestID`=0;
-- Collection of Goods 97179 follows Ott of Tarren Mill (Wowhead Forever series; the Alliance 7642 follows 7641 the same way).
INSERT IGNORE INTO `quest_template_addon` (`ID`) VALUES (97179);
UPDATE `quest_template_addon` SET `PrevQuestID`=97178 WHERE `ID`=97179 AND `PrevQuestID`=0;

