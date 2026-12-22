-- WoW Forever: three Mount Hyjal quests that players finish on live but could not get or finish here.
-- 1) 95611 Rites of Respect (Ketharas 256222): 2026_11_25_56 took Ketharas off as its giver because the Druidic Shrine
--    642518 (spell focus 2287 that the bundle's spell needs) was not in our world. The shrine has stood at Ketharas' grove
--    since 2026_12_03_66 (guid 48175288), and live players hand the quest in there, so Ketharas gives it again.
-- 2) 96622 A Rest Without Pain (Ortak Lomgok 244512, Horde): deliver Ortak's poultice to Enho Runehoof 265862 and Maruke
--    265895 by talking to them. Adds the quest, the two kill-credit entries, both NPCs' talk menus with the live text and
--    the "I have brought a poultice from Ortak for you." option (live options 139999 / 139998), which gives the credit and
--    shows their live answer. Enho and Maruke were faction 7 (attackable by anyone) with no talk flag; live shows them
--    friendly to the Horde like Ortak, so they take Ortak's faction 29.
-- 3) 97010 Blind Vengeance (Maerion Thaelemaches 267097): throw an Explosive Runeshard 276145 (spell 1298707, which sends
--    event 104608) from the Horde Mage Tower. The event now gives the [DNT] Kill Credit 267462 the quest asks for.
--    Live wants the throw from the tower top; ours credits the throw wherever it lands (only the quest gives the shard).
-- Follows: 96622 after 96616 Herbs for the Bruised and Weary, 97010 after 97009 Maerion's Misery (the givers' other live
-- quests; order inferred, the live data has no prerequisite for these two).
-- Quest records, objectives, texts, NPC talk texts (broadcast texts 315623/315624/315627/315628), reactions and where
-- players finished the quests: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS,
-- npcs, creatures, turn_ins, objectives, item_uses. Changed: picked and converted to our tables.
-- Ids: gossip menus and npc_text 90265862/90265863/90265895/90265896. Safe to run again.

-- 1) Rites of Respect
DELETE FROM `creature_queststarter` WHERE `id`=256222 AND `quest`=95611;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,95611,0);

-- 2) A Rest Without Pain (level 57, min 54, live build 71346)
DELETE FROM `quest_template` WHERE `ID`=96622;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96622,2,16848,0,0,1,1.0,0,1.0,0,0,36700168,0,0,0,12261800583900083122,255729,1,0,0,'A Rest Without Pain','Deliver the Hyjal Silphium Poultice to Enho and Maruke.','I would ask one last favor while I have you here, friend. Could you deliver the poultice I have made to two of my companions here in camp?

Enho is in our infirmary to the left. He is very weak but I yet hope he will be able to overcome the infection. I have been spoon-feeding him broth to try to help him regain his strength.

The other is Maruke.

<Ortak hangs his head in silence for a moment.>

You will find her north of here, where we keep the few mounts we have left.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=96622;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(473759,96622,0,0,0,265899,1,0,1,'Poultice Delivered to Enho',71346),
(473760,96622,0,1,1,265900,1,0,1,'Poultice Delivered to Maruke',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=96622;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96622,0,0,96616,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96622;
DELETE FROM `quest_classic_level` WHERE `ID`=96622;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96622,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96622;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96622,2,57);
DELETE FROM `quest_offer_reward` WHERE `ID`=96622;
DELETE FROM `quest_request_items` WHERE `ID`=96622;
DELETE FROM `creature_queststarter` WHERE `quest`=96622;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96622;
DELETE FROM `creature_questender` WHERE `quest`=96622;
DELETE FROM `gameobject_questender` WHERE `quest`=96622;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244512,96622,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244512,96622,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=244512;

-- kill-credit entries the talk options give
DELETE FROM `creature_template` WHERE `entry` IN (265899,265900);
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry` IN (265899,265900);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (265899,265900);
DELETE FROM `creature_classic_level` WHERE `entry` IN (265899,265900);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(265899,0,0,'[DNT] Kill Credit: Poultice Delivered to Enho',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1),
(265900,0,0,'[DNT] Kill Credit: Poultice Delivered to Maruke',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(265899,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(265900,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(265899,0,11686,1.0,1.0,-1),
(265900,0,11686,1.0,1.0,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(265899,60,60),
(265900,60,60);

-- Enho and Maruke: friendly to the Horde, talkable, live talk texts
UPDATE `creature_template` SET `faction`=29, `npcflag`=`npcflag`|1, `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (265862,265895);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (265862,265895);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(265862,90265862,0),
(265895,90265895,0);
DELETE FROM `npc_text` WHERE `ID` IN (90265862,90265863,90265895,90265896);
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES
(90265862,1,315627,71091),
(90265863,1,315628,71091),
(90265895,1,315623,71091),
(90265896,1,315624,71091);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (90265862,90265863,90265895,90265896);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(90265862,90265862,71091),
(90265863,90265863,71091),
(90265895,90265895,71091),
(90265896,90265896,71091);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (90265862,90265895);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90265862,139999,0,0,'I have brought a poultice from Ortak for you.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71091),
(90265895,139998,0,0,'I have brought a poultice from Ortak for you.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71091);
-- the option shows only while that delivery is still open in the quest log
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (90265862,90265895);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,90265862,0,0,0,48,0,473759,0,0,0,0,0,'','Enho Runehoof - poultice option while 96622 objective Enho is 0'),
(15,90265895,0,0,0,48,0,473760,0,0,0,0,0,'','Maruke - poultice option while 96622 objective Maruke is 0');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (265862,265895) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(265862,0,0,1,62,0,100,0,90265862,0,0,0,0,33,265899,0,0,0,0,0,7,0,0,0,0,0,0,0,'Enho Runehoof - On Gossip Option 0 Selected - Quest Credit Poultice Delivered to Enho (96622)'),
(265862,0,1,0,61,0,100,0,0,0,0,0,0,98,90265863,90265863,0,0,0,0,7,0,0,0,0,0,0,0,'Enho Runehoof - On Link - Show his answer'),
(265895,0,0,1,62,0,100,0,90265895,0,0,0,0,33,265900,0,0,0,0,0,7,0,0,0,0,0,0,0,'Maruke - On Gossip Option 0 Selected - Quest Credit Poultice Delivered to Maruke (96622)'),
(265895,0,1,0,61,0,100,0,0,0,0,0,0,98,90265896,90265896,0,0,0,0,7,0,0,0,0,0,0,0,'Maruke - On Link - Show her answer');

-- 3) Blind Vengeance (level 59, min 56, live build 71346)
DELETE FROM `quest_template` WHERE `ID`=97010;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97010,2,616,0,0,3,1.0,0,1.0,0,276145,35651584,0,0,0,18446744073709551615,276337,1,276145,1,'Blind Vengeance','Climb to the top of the Horde Mage Tower and throw an Explosive Runeshard to signal for Maerion Thaelemaches to launch his attack on the demons.','The rune-etched shards are prepared. Dropped from high enough, they''ll shatter upon impact, ripping through armor and demon flesh.

There''s a tower overlooking this wasteland. It will give us the height we need.

We climb. I''ll keep to the shadows and guard your flank.

When we reach the top, signal me by making the first throw. I''ll bring ruin down on them.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=97010;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474771,97010,0,0,0,267462,1,0,1,'Explosive Runeshards detonated',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=97010;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97010,0,0,97009,1);
DELETE FROM `quest_classic_money` WHERE `ID`=97010;
DELETE FROM `quest_classic_level` WHERE `ID`=97010;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97010,59,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97010;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97010,2,59);
DELETE FROM `quest_offer_reward` WHERE `ID`=97010;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(97010,0,0,0,0,0,0,0,0,'Well struck. From above, they broke quickly--just as planned.

You earned this. It will see effective use in your capable hands.

One day I will walk beside others again. When Hyjal is clear of demonic menace once and for all. There is always another front, another corrupter to end.

Be the demons'' fear.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=97010;
DELETE FROM `creature_queststarter` WHERE `quest`=97010;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97010;
DELETE FROM `creature_questender` WHERE `quest`=97010;
DELETE FROM `gameobject_questender` WHERE `quest`=97010;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97010,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97010,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=267097;
-- the runeshard's event 104608 gives the thrower the kill credit
DELETE FROM `event_scripts` WHERE `id`=104608;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`,`Comment`) VALUES
(104608,0,8,267462,0,0,0,0,0,0,'Explosive Runeshard 1298707 (Blind Vengeance 97010) - kill credit 267462 to the thrower');
