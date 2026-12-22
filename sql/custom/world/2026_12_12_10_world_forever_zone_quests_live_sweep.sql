-- Levelling zone quests that could not be finished or differed from live WoW Forever (zone quest sweep, 11 Dec 2026).
-- Source for every change: Efficient Games EG Link data (https://efficient.games, CC BY 4.0): quests.enUS, npcs, loot,
-- turn_ins and quest_prerequisites, all wowf builds 70205-71346. Each block says what live shows. Safe to run twice.

-- 1) Library book quests with no book to loot.
-- Everyday Etiquette 81952, Stonewrought Design 81953 and Basilisks: Should Petrification be Feared? 79535 (librarians
-- 211022/211033) ask for a book item that nothing gave. Live: players opened a "Book" (spell 6477 Opening) or "Research
-- Notes" (spell 22810) and got the item, 1 drop in 1 window each time:
--   object 441250 -> 220348 at 3246.1,-4324.8 (Azshara) - our spawn 48175206 is there, but its loot 123807 had no rows;
--   object 441251 -> 220349 at -7591.0,-1117.2 / -7590.8,-1115.4 (Burning Steppes) - no template, no spawn;
--   object 421526 -> 213165 at -13328.6,-428.5 (Stranglethorn) - no template, no spawn.
-- Templates are the live cache's (object_details: type 3, display 184 size 1 Data0 93 Data1 123808; display 164 size 2
-- Data0 43 Data1 121587); the other fields as our book 441250. Loot ids = the live Data1.
-- Heights: live gives x/y only; z from .playerbot groundz on dev (zoneq-1211-HEIGHTS-OUTPUT): 249.91 is the surface nearest
-- our creature 20005363 (252.8, 4.6 yd away) of 8 stacked surfaces; 16.54 is the terrain. Facing 0, rotation 0, respawn 120 s as 48175206.
-- Like the other library books (2026_11_14_08), each book hides once its quest is turned in.
DELETE FROM `gameobject_template` WHERE `entry` IN (441251,421526);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data20`,`ContentTuningId`,`RequiredLevel`,`VerifiedBuild`) VALUES
(441251,3,184,'Book','','','',1,93,123808,4096,5841,1,71346),
(421526,3,164,'Research Notes','','','',2,43,121587,4096,5841,1,71346);
DELETE FROM `gameobject_loot_template` WHERE `Entry` IN (123807,123808,121587);
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(123807,0,220348,100,0,1,0,1,1,'Book 441250 - Everyday Etiquette (live EG Link)'),
(123808,0,220349,100,0,1,0,1,1,'Book 441251 - Stonewrought Design (live EG Link)'),
(121587,0,213165,100,0,1,0,1,1,'Research Notes 421526 - Basilisks quest book (live EG Link)');
DELETE FROM `gameobject` WHERE `guid` IN (48189000,48189001);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(48189000,441251,0,'0',-7590.9,-1116.3,249.91,0,0,0,0,1,120,255,1),
(48189001,421526,0,'0',-13328.6,-428.5,16.54,0,0,0,0,1,120,255,1);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=8 AND `SourceEntry` IN (441250,441251,421526);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(32,8,441250,0,0,8,0,81952,0,0,1,'Library book object 441250: hidden once its book quest 81952 is turned in'),
(32,8,441251,0,0,8,0,81953,0,0,1,'Library book object 441251: hidden once its book quest 81953 is turned in'),
(32,8,421526,0,0,8,0,79535,0,0,1,'Library book object 421526: hidden once its book quest 79535 is turned in');

-- 2) Kog'thug the Brave 253527 (Nomadic Bristleback chief, Desolace/Feralas border) had faction 12 (Stormwind), hostile to the
-- Horde, but live Horde characters turned in Passing the Blame 93601 and Corpsefeeder's Carapace 93574 to him (turn_ins).
-- Quest giver for both sides like the Hyjal givers in 2026_12_11_45: faction 35. Title as the live cache ("Nomadic
-- Bristleback Chief").
UPDATE `creature_template` SET `faction`=35, `subname`='Nomadic Bristleback Chief' WHERE `entry`=253527;

-- 3) Optional lead-in quests that our data made required. Live characters took these quests without having done the
-- lead-in (quest_prerequisites: the lead-in is not among the quests every character had done first; 2-4 characters each):
--   464 War Banners and 98221 From the Ashes <- 473 Report to Captain Stoutfist; 769 Kodo Hide Bag <- 768 Gathering Leather;
--   1275 Researching the Corruption <- 3765 The Corruption Abroad; 2873 Stoley's Shipment <- 2872 Stoley's Debt;
--   4768 The Darkstone Tablet <- 4769 Vivian Lagrave and the Darkstone Tablet; 5082 Threat of the Winterfall <- 6603 Trouble
--   in Winterspring!; 5211 Defenders of Darrowshire <- 5241 Uncle Carlin.
-- 91209 Continue Your Training was taken with 91208 Coming to Terms still open (both after 90902 Rediscovering the Light):
-- it follows 90902 like 91208 does.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=464 AND `PrevQuestID`=473;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=98221 AND `PrevQuestID`=473;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=769 AND `PrevQuestID`=768;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=1275 AND `PrevQuestID`=3765;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=2873 AND `PrevQuestID`=2872;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=4768 AND `PrevQuestID`=4769;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=5082 AND `PrevQuestID`=6603;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=5211 AND `PrevQuestID`=5241;
UPDATE `quest_template_addon` SET `PrevQuestID`=90902 WHERE `ID`=91209 AND `PrevQuestID`=91208;

-- 4) Could I get a Fishing Flier? (Stranglethorn Fishing Extravaganza): the turn-in NPCs were swapped. Live: Grinkle 15116
-- gives and takes 8228. Ours had Grinkle taking 8229 and Barrus 15119 taking 8228, and the event list gave each NPC the
-- other's quest. Each NPC now gives and takes its own (Barrus 8229 by the same pattern, INFERRED: no live record of 8229).
DELETE FROM `creature_questender` WHERE `quest` IN (8228,8229) AND `id` IN (15116,15119);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES (15116,8228),(15119,8229);
DELETE FROM `creature_queststarter` WHERE `quest` IN (8228,8229) AND `id` IN (15116,15119);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES (15116,8228),(15119,8229);
DELETE FROM `game_event_creature_quest` WHERE `quest` IN (8228,8229) AND `id` IN (15116,15119);
INSERT INTO `game_event_creature_quest` (`eventEntry`,`id`,`quest`) VALUES (14,15116,8228),(14,15119,8229);

-- 5) Three Kings of Flame 8961 could not be finished. Live asks for 4 items: 21987, 21988, Ash of Asharell 279415 and the
-- Hallowed Brazier 22014. Ours asked for those plus the old vanilla 21989 (the Forever quest dropped it), and nothing
-- dropped 279415: Executor Asharell 270451 (summoned at the Forgotten Brazier, 2026_12_05_40) had no loot.
-- INFERRED: 100% quest drop from Asharell (NorgannonDB and QuestieDB name him as its source; no rate anywhere).
DELETE FROM `quest_objectives` WHERE `ID`=90089616 AND `QuestID`=8961 AND `ObjectID`=21989;
UPDATE `creature_template_difficulty` SET `LootID`=270451 WHERE `Entry`=270451 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=270451 AND `ItemType`=0 AND `Item`=279415;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(270451,0,279415,100,1,1,0,1,1,'Executor Asharell - Ash of Asharell (Three Kings of Flame 8961)');

-- 6) Quest-bound item objectives came back with later imports (2026_11_14_42 Alcaz, 2026_11_20_88 Blackmaw,
-- 2026_11_29_50 Everlake, 2026_12_02_26 Velician). With Flags2 bit 1 the core never puts the item in the bags and the
-- 1.60 client shows no count (see 2026_11_06_60). None of these items has an on-use spell. Cleared again; Traditions of
-- the Bluff 476015 keeps its bit on purpose (2026_12_10_23).
UPDATE `quest_objectives` SET `Flags2`=`Flags2` & ~1 WHERE `Type`=1 AND `ID` IN (384644,464120,464239,472871,473007,480570);
