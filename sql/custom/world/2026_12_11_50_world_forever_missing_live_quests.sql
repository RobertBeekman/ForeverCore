-- Missing live quests, kit mq1-1211 (11 Dec 2026): quests live NPCs offer that the realm lacked.
-- Quest records, objectives, quest texts (progress and reward text), givers and takers, NPC talk texts (broadcast texts
-- 314595/315067), object 660652 and where players finished objectives: Data from Efficient Games (https://efficient.games),
-- licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf
-- quests.enUS, texts.enUS, npcs, objectives, item_uses, object_details.enUS, quest_prerequisites (builds 71037-71346).
-- Changed: picked and converted to our tables. Lines marked INFERRED are not in any live data.
-- Most of the mechanics these quests need are already on the realm (Everlake import 2026_11_27_20 and Riverglades files)
-- but were never reachable because the quests themselves were missing.
-- Ids: area trigger create properties/spawn 48188900, kill credit templates 264707/268220 (live ids, [DNT]),
-- gossip menu + npc_text 90263757/90263758, gameobject guid 48188000. Safe to run again: every row is deleted by key first.

-- 1) 2954 The Stone Watcher (Tanaris, Uldum Pedestal 142343): live offers it at the pedestal (EG npcs objects 142343). The realm
--    lost the pedestal's starter row, so both Seeing What Happens chains (2946 Alliance, 2966 Horde) stopped there.
DELETE FROM `gameobject_queststarter` WHERE `id`=142343 AND `quest`=2954;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (142343,2954,0);

-- 92009 Crate Expectations (level 56, min 54, live build 71346): Nami in Everlook gives it after Premiere Parts 92008 (live nextQuestId), Kaylaena Springwhisper takes it. The crate 250725 is the start item (2 h limit); area trigger 39304 at the workshop (already on the realm, spawn 9500101) gives the delivery objective.
DELETE FROM `quest_template` WHERE `ID`=92009;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(92009,2,616,0,92011,5,1.0,0,1.0,0,250725,0,0,0,7200,18446744073709551615,'Crate Expectations','Gently transport the crate of parts and baubles to Kaylaena Springwhisper in Mount Hyjal.','There''s something you should know about this order. There''s a few inverted mana cells padded as well as I could at the bottom of the box. The cells have a tendency to discharge when they get bumped, and when not stabilized in time. It takes about two hours for the contents to fizzle.

Kaylaena will know what to do when she receives them, but I suggest going slow if you''re going to ride saddled up Mount Hyjal.

If you need a refill, come back and I''ll top off the canisters. Be careful, you know?','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=92009;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(463923,92009,19,0,1,39304,0,0,1,'Shipment delivered to Mount Hyjal before it expires',71346),
(464541,92009,1,1,0,250725,1,0,1,NULL,71346);
DELETE FROM `quest_template_addon` WHERE `ID`=92009;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92009,0,0,92008,1);
DELETE FROM `quest_classic_money` WHERE `ID`=92009;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92009,14500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92009;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92009,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92009;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92009,2,56);
DELETE FROM `quest_request_items` WHERE `ID`=92009;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (92009,0,0,0,0,'Haven''t found yourself around Winterspring either, huh? That''s okay, I''ve got plenty around here to do in the meantime!',71346);
DELETE FROM `quest_offer_reward` WHERE `ID`=92009;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (92009,0,0,0,0,0,0,0,0,'Hey, you made it back in one piece! I knew you could do it, and that crate looks no worse for the wear!

Let me take care of those inverted mana cells, I know how much trouble they are to ship in a package. That... may have been why I was putting off this chore for so long.',71346);
DELETE FROM `creature_queststarter` WHERE `quest`=92009;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92009;
DELETE FROM `creature_questender` WHERE `quest`=92009;
DELETE FROM `gameobject_questender` WHERE `quest`=92009;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (228216,92009,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92009,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (228216,249235);

-- 92016 Rootwork (level 60, min 56, live build 71346): Marn Euhorn gives and takes it. Objective: server area trigger 42746 "Nordrassil's deep roots examined", which the realm lacks; added below at the point where a live player got it (EG objectives 71091: map 1 5462.4 -3498.9).
DELETE FROM `quest_template` WHERE `ID`=92016;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(92016,2,616,0,0,3,1.0,0,1.0,0,0,8,0,0,0,18446744073709551615,'Rootwork','Enter the Well of Eternity and examine the roots of Nordrassil.','The roots of Nordrassil stretch far and deep, thicker than riverbanks and older than memory. Such great size carries a great hunger. In healthy times, they drink of decay and renewal alike, drawing strength from the endless turning of the natural cycle.

But Hyjal has been wounded, its soil fouled by demonic venom.

Descend into the deepest depths of the Well of Eternity. Study the roots there closely. We must know whether they have drawn in too much corruption... or if the World Tree may yet endure.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=92016;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(463944,92016,19,0,1,42746,0,0,1,'Nordrassil''s deep roots examined',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=92016;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92016,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92016;
DELETE FROM `quest_classic_level` WHERE `ID`=92016;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92016,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92016;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92016,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=92016;
DELETE FROM `quest_offer_reward` WHERE `ID`=92016;
DELETE FROM `creature_queststarter` WHERE `quest`=92016;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92016;
DELETE FROM `creature_questender` WHERE `quest`=92016;
DELETE FROM `gameobject_questender` WHERE `quest`=92016;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,92016,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,92016,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (264795);
-- Area trigger 42746 (Blizzard's server id, IsCustom 0 so the objective names it), create properties + static spawn 48188900:
-- a cylinder of radius 20 from z 1490 up 90 yards over EG Link's point. Shape, size and height are INFERRED (live's are not
-- public; the Power Wash trigger 42773 at the same pool sits at z 1530, pool floor about 1534). Only players with Rootwork
-- not yet complete trigger it.
DELETE FROM `areatrigger_template` WHERE `Id`=42746 AND `IsCustom`=0;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES (42746,0,0,0,0,0);
DELETE FROM `areatrigger_create_properties` WHERE `Id`=48188900 AND `IsCustom`=1;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`TimeToTargetScale`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`ScriptName`,`VerifiedBuild`) VALUES
(48188900,1,42746,0,0,0,0,0,0,-1,0,0,NULL,0,4,20,20,90,90,0,0,0,0,'',0);
DELETE FROM `areatrigger` WHERE `SpawnId`=48188900;
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48188900,48188900,1,1,'0',5462.4,-3498.9,1490,0,1,0,0,'','Quest 92016 Rootwork - Nordrassil''s deep roots examined (area trigger 42746)',0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=28 AND `SourceGroup`=42746;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(28,42746,0,0,0,47,0,92016,8,0,0,0,0,'','Nordrassil roots trigger 42746 - Rootwork (92016) incomplete');

-- 96301 Power Wash (level 60, min 54, live build 71309): Marn Euhorn gives and takes it. The Venom-dripping Heart 274162 is the start item; the well trigger 42773 that swaps it for the Vacant Heart 274163 is already on the realm (2026_11_27_20, part 2026_11_26_80). No live data says which quest comes first, so it has none.
DELETE FROM `quest_template` WHERE `ID`=96301;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96301,2,616,0,0,2,1.0,0,1.0,0,274162,0,0,0,0,18446744073709551615,'Power Wash','Enter the Well of Eternity and observe its effects on the Venom-dripping Heart.','With the venomous, poisonous heart of the chimaera Ghansurok in hand, soak in the ancient waters of the Well of Eternity.

Watch closely how the waters react to the corruption, how nature remembers what systemic corruption has tried to unmake.

Bring the organ back to me, and together we will read the signs it bears, and learn whether balance can yet be restored... or if the wound runs too deep.','','',71309);
DELETE FROM `quest_objectives` WHERE `QuestID`=96301;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(473080,96301,19,0,0,42773,0,0,1,'Well of Eternity entered with the chimaera heart',71309),
(473159,96301,1,1,1,274163,1,0,1,NULL,71309);
DELETE FROM `quest_template_addon` WHERE `ID`=96301;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96301,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96301;
DELETE FROM `quest_classic_level` WHERE `ID`=96301;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96301,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96301;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96301,2,60);
DELETE FROM `quest_request_items` WHERE `ID`=96301;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (96301,0,0,0,0,'The potency of the Well of Eternity, and its various effects, seem to always be shifting.',71309);
DELETE FROM `quest_offer_reward` WHERE `ID`=96301;
DELETE FROM `creature_queststarter` WHERE `quest`=96301;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96301;
DELETE FROM `creature_questender` WHERE `quest`=96301;
DELETE FROM `gameobject_questender` WHERE `quest`=96301;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,96301,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,96301,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (264795);

-- 92959 The Dying Ancients (level 56, min 55, live build 71346): Fraxinus gives and takes it, after Bark Bite 91770 (Fraxinus takes that one; it is in every live player's done-list before 92959; order INFERRED). The Seed of the Ancients 248975 is the start item; Sunderbark 248709, his corpse click and Planting Seed 1246989 (client KILL_CREDIT2 268220) are already on the realm (2026_11_27_20, part 2026_11_26_89).
DELETE FROM `quest_template` WHERE `ID`=92959;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(92959,2,616,1,0,6,1.0,0,1.0,0,248975,36700160,0,0,0,18446744073709551615,276754,1,248975,1,'The Dying Ancients','Hunt down and destroy the corrupted ancient Sunderbark, then plant a seed in his remains.','This corruption... seeps into my limbs, my roots. I am not the only one. Other ancients... have felt this corruption as well.

One of my oldest friends... Sunderbark... the corruption has broken him, made him a creature of rage and pain. It is... too late to save him, now.

Go to the corrupted pool to the east... strike the corrupted tree and he will come.

Take this seed... and plant it in his remains when the deed is done. With care... something good can still grow from this sorrow.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=92959;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475157,92959,0,0,0,268220,1,0,1,'Seed planted in Sunderbark''s remains',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=92959;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92959,0,0,91770,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92959;
DELETE FROM `quest_classic_level` WHERE `ID`=92959;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92959,56,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92959;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92959,2,56);
DELETE FROM `quest_request_items` WHERE `ID`=92959;
DELETE FROM `quest_offer_reward` WHERE `ID`=92959;
DELETE FROM `creature_queststarter` WHERE `quest`=92959;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92959;
DELETE FROM `creature_questender` WHERE `quest`=92959;
DELETE FROM `gameobject_questender` WHERE `quest`=92959;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (248366,92959,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (248366,92959,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (248366);
-- the objective's credit entry 268220 had no template on the realm (live id, name from the objective)
DELETE FROM `creature_template` WHERE `entry` IN (268220,264707);
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry` IN (268220,264707);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (268220,264707);
DELETE FROM `creature_classic_level` WHERE `entry` IN (268220,264707);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(268220,0,0,'[DNT] Sunderbark kill credit',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1),
(264707,0,0,'[DNT] Kill Credit: Decide What to do with Felflick',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(268220,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(264707,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(268220,0,11686,1.0,1.0,-1),
(264707,0,11686,1.0,1.0,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(268220,60,60),
(264707,60,60);

-- 95316 The Experimental Method (level 57, min 54, live build 71346): Curious Crow gives and takes it. Follows Prickly Pinecones 96262 (INFERRED from the text: "Take these pinecones"). The Slimy Pinecone 273323 is the start item; the four workstation credit triggers, their SmartAI and the spell target conditions are already on the realm (2026_11_27_20, part 2026_11_26_86).
DELETE FROM `quest_template` WHERE `ID`=95316;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`ItemDrop1`,`ItemDropQuantity1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95316,2,616,0,0,5,1.0,0,1.0,0,273323,36700160,0,0,0,18446744073709551615,275832,1,275833,1,273323,1,'The Experimental Method','Use the pinecones to destroy the Ashen Reign workstations.','Alright dirtwalker, you may have noticed the combination of pinecones and fel-infused slime is quite disgusting, if you ask me. It is, however, also very dangerous-- which is just what we need!

Take these pinecones and carefully--I repeat, carefully--make your way to the nearby warlock encampment. Once there, use these items to wreak havoc upon their precious workstations.

I am sure the results will be amusing for you to watch firsthand! This should certainly slow them down.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=95316;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(472684,95316,0,0,1,263806,1,0,1,'Vessel Workstation disrupted',71346),
(472685,95316,0,1,2,263808,1,0,1,'Disease Workstation disrupted',71346),
(472686,95316,0,2,3,263807,1,0,1,'Alchemy Workstation disrupted',71346),
(472687,95316,0,3,4,264352,1,0,1,'Slime Workstation disrupted',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=95316;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95316,0,0,96262,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95316;
DELETE FROM `quest_classic_level` WHERE `ID`=95316;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95316,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95316;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95316,2,57);
DELETE FROM `quest_request_items` WHERE `ID`=95316;
DELETE FROM `quest_offer_reward` WHERE `ID`=95316;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95316,0,0,0,0,0,0,0,0,'Ha! I could see the explosions from here. That will set those meddling mortals back for at least a while.

Well done, dirtwalker, well done!

<The crow lets out a series of strange caws you realize is laughter.>

Don''t fret, the land will eventually heal. You have done much to start the process, and for that both myself and the mountain thank you.',71346);
DELETE FROM `creature_queststarter` WHERE `quest`=95316;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95316;
DELETE FROM `creature_questender` WHERE `quest`=95316;
DELETE FROM `gameobject_questender` WHERE `quest`=95316;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,95316,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,95316,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (257753);

-- 95602 Sickening Lights (level 40, min 36, live build 71346): Clubtoe gives and takes it (Horde), after Digging for Answers 94727 (Clubtoe takes that one; it is in every live player's done-list before 95602; order INFERRED).
DELETE FROM `quest_template` WHERE `ID`=95602;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95602,2,16591,0,95427,5,1.0,0,1.0,0,0,36700168,16384,0,0,12261800583900083122,2782,5,0,'Sickening Lights','Destroy $1oa Twilight Ritual Circles found throughout the caves underneath Sunnyglade.','Me hate smashing rock. All day me smash. Chogg''Zac say so. He big boss. Say we smash tinies, but now we work for tinies. That stupid.

Why smash rock? Me no know. Find shiny light in rocks. Chogg''Zac like shiny, me guess. Are you here for shiny light too? Others won''t like that. They really like light. They draw pictures with it.

Clubtoe not get it. Light make Clubtoe feel sick. Me hate light. Me want SMASH shiny pictures! But Chogg''Zac be mad. Squish Clubtoe. That bad. But someone should.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=95602;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(471034,95602,0,0,0,272603,5,0,1,'Twilight Ritual Circle destroyed',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=95602;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95602,0,0,94727,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95602;
DELETE FROM `quest_classic_level` WHERE `ID`=95602;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95602,40,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95602;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95602,2,40);
DELETE FROM `quest_request_items` WHERE `ID`=95602;
DELETE FROM `quest_offer_reward` WHERE `ID`=95602;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (95602,0,0,0,0,0,0,0,0,'Clubtoe feel better already! You smash lots of shiny pictures? Were others mad?',71346);
DELETE FROM `creature_queststarter` WHERE `quest`=95602;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95602;
DELETE FROM `creature_questender` WHERE `quest`=95602;
DELETE FROM `gameobject_questender` WHERE `quest`=95602;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260931,95602,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260931,95602,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (260931);
-- Destroying a Twilight Ritual Circle 262006 counts the objective's credit 272603. 2026_11_27_20 meant to set this but only
-- added its template where none existed, and 2026_11_20_96 had made one already, so the link was never there. INFERRED
-- (no live source names the link; 272603 is the objective of 95602 only).
UPDATE `creature_template` SET `KillCredit1`=272603 WHERE `entry`=262006;

-- 96322 A Revenge Now Bitter (level 58, min 54, live build 71346): Felflick gives it after Amalgamated Marrow 96255 (live nextQuestId), Curious Crow takes it. The objective 264707 "Decide What to do with Felflick" is a talk choice: give him the iron key or not (live options 139703/139702). Either one counts (INFERRED: the Crow's live reward text follows the key in both cases), then the player picks one of the two rewards.
DELETE FROM `quest_template` WHERE `ID`=96322;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96322,2,616,0,0,6,1.0,0,1.0,0,0,34603016,0,0,0,18446744073709551615,275837,1,275838,1,'A Revenge Now Bitter','Speak to Felflick.','You know, for a mortal I''m impressed with how easily you follow orders.

You just went in there and killed all of those people without batting an eye!

Ahhhh... but now it''s time for YOUR end of the deal, ''friend''. I''ve helped you dismantle the moronic Ashen Reign, take out their leaders and cripple their operations here.

I think I''ve earned my freedom.

<Felflick''s eyes glimmer in anticipation.>','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=96322;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(472838,96322,0,0,0,264707,1,0,1,'Decide What to do with Felflick',71346);
DELETE FROM `quest_template_addon` WHERE `ID`=96322;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96322,0,0,96255,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96322;
DELETE FROM `quest_classic_level` WHERE `ID`=96322;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96322,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96322;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96322,2,58);
DELETE FROM `quest_request_items` WHERE `ID`=96322;
DELETE FROM `quest_offer_reward` WHERE `ID`=96322;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (96322,0,0,0,0,0,0,0,0,'<The crow looks bemused as you recount your time with Felflick and what you''ve learned.>

Oh, no. The key didn''t work? Shame. I guess any old key you find in the dirt might not be the correct one, hum? But what would a little crow like me know of such things?

And you''re sure they said the word ''Blackthorne''? Interesting.

Anyhow, two demons with one stone as they say. It would seem we''ve at least stemmed the threat for the time being.

Well done, dirtwalker. I hereby pronounce you as my underwing!',71346);
DELETE FROM `creature_queststarter` WHERE `quest`=96322;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96322;
DELETE FROM `creature_questender` WHERE `quest`=96322;
DELETE FROM `gameobject_questender` WHERE `quest`=96322;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263757,96322,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96322,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (257753,263757);
-- Felflick's talk menu: his live greeting (broadcast text 314595); while 96322 is open and undecided, his key text (315067)
-- and the two live options. He had no talk menu on the realm.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `AIName`='SmartAI' WHERE `entry`=263757;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=263757;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (263757,90263757,71346);
DELETE FROM `npc_text` WHERE `ID` IN (90263757,90263758);
INSERT INTO `npc_text` (`ID`,`Probability0`,`BroadcastTextID0`,`VerifiedBuild`) VALUES
(90263757,1,314595,71346),
(90263758,1,315067,71346);
DELETE FROM `gossip_menu` WHERE `MenuID`=90263757;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(90263757,90263757,71346),
(90263757,90263758,71346);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=90263757;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(90263757,139702,0,0,'<Don''t give Felflick the key.>',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71346),
(90263757,139703,1,0,'<Give Felflick the iron key.>',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71346);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (14,15) AND `SourceGroup`=90263757;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(14,90263757,90263758,0,0,9,0,96322,0,0,0,0,0,'','Felflick - key text while A Revenge Now Bitter (96322) is taken'),
(14,90263757,90263758,0,0,48,0,472838,0,0,0,0,0,'','Felflick - key text while the decision is still open'),
(14,90263757,90263757,0,0,48,0,472838,0,0,1,0,0,'','Felflick - greeting unless the decision is open'),
(14,90263757,90263757,0,1,9,0,96322,0,0,1,0,0,'','Felflick - greeting when 96322 is not taken'),
(15,90263757,0,0,0,9,0,96322,0,0,0,0,0,'','Felflick - option only while 96322 is taken'),
(15,90263757,0,0,0,48,0,472838,0,0,0,0,0,'','Felflick - option only while undecided'),
(15,90263757,1,0,0,9,0,96322,0,0,0,0,0,'','Felflick - option only while 96322 is taken'),
(15,90263757,1,0,0,48,0,472838,0,0,0,0,0,'','Felflick - option only while undecided');
DELETE FROM `smart_scripts` WHERE `entryorguid`=263757 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(263757,0,0,2,62,0,100,0,90263757,0,0,0,0,33,264707,0,0,0,0,0,7,0,0,0,0,0,0,0,'Felflick - On Gossip Option 0 (keep the key) - Quest Credit Decide What to do with Felflick (96322)'),
(263757,0,1,2,62,0,100,0,90263757,1,0,0,0,33,264707,0,0,0,0,0,7,0,0,0,0,0,0,0,'Felflick - On Gossip Option 1 (give the key) - Quest Credit Decide What to do with Felflick (96322)'),
(263757,0,2,0,61,0,100,0,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Felflick - On Link - Close Gossip');

-- 96776 An'she's Radiance (level 51, min 43, live build 71346): Olana Brighthoof in Mulgore gives and takes it (Horde dungeon quest). An'she's Radiance 277140 comes from the Shard of Pure Light 660652 in Maraudon, which the realm did not have.
DELETE FROM `quest_template` WHERE `ID`=96776;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96776,2,2100,81,0,6,1.95,0,1.0,0,0,8,0,0,0,12261800583900083122,2787,7,30000,81,7,0,'An''she''s Radiance','Recover the crystal known as An''she''s Radiance from Maraudon.','I have had a vision.

Deep in the place known as Maraudon, past the earth song falls, there is a chamber filled with brilliant white crystals and guarded by mighty giants. At the highest part of this chamber is a crystal of exceptional brilliance. It is an aspect of the sun god, the right eye of the Earthmother herself--An''she.

I''ve dreamed of its radiance and it calls to me. $c, remove An''she''s Radiance from that place and bring it here where it belongs, under the open skies of Mulgore.','','',71346);
DELETE FROM `quest_objectives` WHERE `QuestID`=96776;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475473,96776,1,0,0,277140,1,0,1,NULL,71346);
DELETE FROM `quest_template_addon` WHERE `ID`=96776;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96776,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96776;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96776,13781,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96776;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96776,51,43,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96776;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96776,2,51);
DELETE FROM `quest_request_items` WHERE `ID`=96776;
DELETE FROM `quest_offer_reward` WHERE `ID`=96776;
DELETE FROM `creature_queststarter` WHERE `quest`=96776;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96776;
DELETE FROM `creature_questender` WHERE `quest`=96776;
DELETE FROM `gameobject_questender` WHERE `quest`=96776;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (268557,96776,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (268557,96776,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (268557);
-- Shard of Pure Light 660652: live object record (EG object_details 71139: type 3 chest, display 127190, size 1, its live data
-- fields as given, quest item 277140). Loot 142141 (its live loot id) holds only An'she's Radiance, for players on 96776.
-- Spot INFERRED: no live source gives one; Wowhead Forever's comment on item 277140 says "its behind the Mountain Giant
-- Boss" (Landslide 12203), so it stands 8 yards behind Landslide's spawn (guid 20089018) at his height. 2 min respawn INFERRED.
DELETE FROM `gameobject_template` WHERE `entry`=660652;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(660652,3,127190,'Shard of Pure Light','','','',1,0,142141,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4097,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71139);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=660652;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (660652,0,277140,71139);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=142141;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(142141,0,277140,100,1,1,0,1,1,'Shard of Pure Light - An''she''s Radiance (96776)');
DELETE FROM `gameobject` WHERE `guid`=48188000;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48188000,660652,349,0,0,'1',0,0,0,-1,364.29,-182.98,-59.8156,0.3142,0,0,0.156434,0.987688,120,255,1,'',NULL,0);
