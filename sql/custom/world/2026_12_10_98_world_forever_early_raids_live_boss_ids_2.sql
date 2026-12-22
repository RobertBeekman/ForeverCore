-- Hyjal Summit / Barrow Deeps early raids, part 2 of the live creature ids (part 1: 2026_12_10_97). Ids from ForeverDB (forever-db,
-- GPL-3.0; Data from ForeverDB.net), matched by each id's client loot list (facts only). Lower confidence than part 1, the match
-- for each is given below. With these all 16 ForeverDB raid loot lists sit on a boss.
-- Time-Lost Battalion 8387002 -> 263564: Legionstriders 278266 is on both lists (wowtbc and this id)
-- Sylvestris Dusksong 8387003 -> 257638: Stormwraith's Talon, Dusksong Dungarees; the encounter's loot sits on Sylvestris
-- Anara Chillwind 8387005 -> 249787: 9 of our 10 Anara (Priestess of the Eclipse) items
-- Elder Minderel 8387006 -> 253861: Waistband of Ala'ro; Minderel is The Restoration of Ala'ro
-- Nythus the Dreambound 8387014 -> 250078: Dreambound Husk
-- Amethrax 8387020 -> 259907: Gemcutter's Grips and Ring of Violet Diamonds are on both lists

DELETE FROM `creature_template` WHERE `entry` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `creature_classic_level` WHERE `entry` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (263564,257638,249787,253861,250078,259907);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (263564,257638,249787,253861,250078,259907);

-- Time-Lost Battalion
UPDATE `creature_template` SET `entry` = 263564 WHERE `entry` = 8387002;
UPDATE `creature_template_difficulty` SET `Entry` = 263564, `LootID` = IF(`LootID` = 8387002, 263564, `LootID`) WHERE `Entry` = 8387002;
UPDATE `creature_template_model` SET `CreatureID` = 263564 WHERE `CreatureID` = 8387002;
UPDATE `creature_classic_level` SET `entry` = 263564 WHERE `entry` = 8387002;
UPDATE `creature_classic_stats` SET `entry` = 263564 WHERE `entry` = 8387002;
UPDATE `smart_scripts` SET `entryorguid` = 263564 WHERE `source_type` = 0 AND `entryorguid` = 8387002;
UPDATE `creature_loot_template` SET `Entry` = 263564 WHERE `Entry` = 8387002;
UPDATE `creature` SET `id` = 263564 WHERE `id` = 8387002 AND `guid` BETWEEN 48181000 AND 48181099;

-- Sylvestris Dusksong
UPDATE `creature_template` SET `entry` = 257638 WHERE `entry` = 8387003;
UPDATE `creature_template_difficulty` SET `Entry` = 257638, `LootID` = IF(`LootID` = 8387003, 257638, `LootID`) WHERE `Entry` = 8387003;
UPDATE `creature_template_model` SET `CreatureID` = 257638 WHERE `CreatureID` = 8387003;
UPDATE `creature_classic_level` SET `entry` = 257638 WHERE `entry` = 8387003;
UPDATE `creature_classic_stats` SET `entry` = 257638 WHERE `entry` = 8387003;
UPDATE `smart_scripts` SET `entryorguid` = 257638 WHERE `source_type` = 0 AND `entryorguid` = 8387003;
UPDATE `creature_loot_template` SET `Entry` = 257638 WHERE `Entry` = 8387003;
UPDATE `creature` SET `id` = 257638 WHERE `id` = 8387003 AND `guid` BETWEEN 48181000 AND 48181099;

-- Anara Chillwind
UPDATE `creature_template` SET `entry` = 249787 WHERE `entry` = 8387005;
UPDATE `creature_template_difficulty` SET `Entry` = 249787, `LootID` = IF(`LootID` = 8387005, 249787, `LootID`) WHERE `Entry` = 8387005;
UPDATE `creature_template_model` SET `CreatureID` = 249787 WHERE `CreatureID` = 8387005;
UPDATE `creature_classic_level` SET `entry` = 249787 WHERE `entry` = 8387005;
UPDATE `creature_classic_stats` SET `entry` = 249787 WHERE `entry` = 8387005;
UPDATE `smart_scripts` SET `entryorguid` = 249787 WHERE `source_type` = 0 AND `entryorguid` = 8387005;
UPDATE `creature_loot_template` SET `Entry` = 249787 WHERE `Entry` = 8387005;
UPDATE `creature` SET `id` = 249787 WHERE `id` = 8387005 AND `guid` BETWEEN 48181000 AND 48181099;

-- Elder Minderel
UPDATE `creature_template` SET `entry` = 253861 WHERE `entry` = 8387006;
UPDATE `creature_template_difficulty` SET `Entry` = 253861, `LootID` = IF(`LootID` = 8387006, 253861, `LootID`) WHERE `Entry` = 8387006;
UPDATE `creature_template_model` SET `CreatureID` = 253861 WHERE `CreatureID` = 8387006;
UPDATE `creature_classic_level` SET `entry` = 253861 WHERE `entry` = 8387006;
UPDATE `creature_classic_stats` SET `entry` = 253861 WHERE `entry` = 8387006;
UPDATE `smart_scripts` SET `entryorguid` = 253861 WHERE `source_type` = 0 AND `entryorguid` = 8387006;
UPDATE `creature_loot_template` SET `Entry` = 253861 WHERE `Entry` = 8387006;
UPDATE `creature` SET `id` = 253861 WHERE `id` = 8387006 AND `guid` BETWEEN 48181000 AND 48181099;

-- Nythus the Dreambound
UPDATE `creature_template` SET `entry` = 250078 WHERE `entry` = 8387014;
UPDATE `creature_template_difficulty` SET `Entry` = 250078, `LootID` = IF(`LootID` = 8387014, 250078, `LootID`) WHERE `Entry` = 8387014;
UPDATE `creature_template_model` SET `CreatureID` = 250078 WHERE `CreatureID` = 8387014;
UPDATE `creature_classic_level` SET `entry` = 250078 WHERE `entry` = 8387014;
UPDATE `creature_classic_stats` SET `entry` = 250078 WHERE `entry` = 8387014;
UPDATE `smart_scripts` SET `entryorguid` = 250078 WHERE `source_type` = 0 AND `entryorguid` = 8387014;
UPDATE `creature_loot_template` SET `Entry` = 250078 WHERE `Entry` = 8387014;
UPDATE `creature` SET `id` = 250078 WHERE `id` = 8387014 AND `guid` BETWEEN 48181000 AND 48181099;

-- Amethrax
UPDATE `creature_template` SET `entry` = 259907 WHERE `entry` = 8387020;
UPDATE `creature_template_difficulty` SET `Entry` = 259907, `LootID` = IF(`LootID` = 8387020, 259907, `LootID`) WHERE `Entry` = 8387020;
UPDATE `creature_template_model` SET `CreatureID` = 259907 WHERE `CreatureID` = 8387020;
UPDATE `creature_classic_level` SET `entry` = 259907 WHERE `entry` = 8387020;
UPDATE `creature_classic_stats` SET `entry` = 259907 WHERE `entry` = 8387020;
UPDATE `smart_scripts` SET `entryorguid` = 259907 WHERE `source_type` = 0 AND `entryorguid` = 8387020;
UPDATE `creature_loot_template` SET `Entry` = 259907 WHERE `Entry` = 8387020;
UPDATE `creature` SET `id` = 259907 WHERE `id` = 8387020 AND `guid` BETWEEN 48181000 AND 48181099;

-- loot: the forever-db items the Battalion and Amethrax lists lacked, and a list for Nythus (he had gold only), 1 item per kill
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181815 OR ((`Entry`=48181802 AND `Item`=278254) OR (`Entry`=48181802 AND `Item`=278520) OR (`Entry`=48181812 AND `Item`=278614) OR (`Entry`=48181812 AND `Item`=278658) OR (`Entry`=48181812 AND `Item`=278662) OR (`Entry`=48181812 AND `Item`=278919));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181802,0,278254,0,0,1,1,1,1,'Time-Lost Battalion: Footwraps of the Fallen Watch'),
(48181802,0,278520,0,0,1,1,1,1,'Time-Lost Battalion: Moonscribe Trousers'),
(48181812,0,278614,0,0,1,1,1,1,'Amethrax: Strataspike'),
(48181812,0,278658,0,0,1,1,1,1,'Amethrax: Crystalline Rampart'),
(48181812,0,278662,0,0,1,1,1,1,'Amethrax: Garb of Endless Gleam'),
(48181812,0,278919,0,0,1,1,1,1,'Amethrax: Pulsewalker Boots'),
(48181815,0,278394,0,0,1,1,1,1,'Nythus the Dreambound: Drake Root Pauldrons'),
(48181815,0,278405,0,0,1,1,1,1,'Nythus the Dreambound: Despair''s End'),
(48181815,0,278429,0,0,1,1,1,1,'Nythus the Dreambound: Dreambound Husk'),
(48181815,0,278464,0,0,1,1,1,1,'Nythus the Dreambound: Gloves of Bitter Service'),
(48181815,0,278473,0,0,1,1,1,1,'Nythus the Dreambound: Sky-Shorn Bracers'),
(48181815,0,278475,0,0,1,1,1,1,'Nythus the Dreambound: Gorget of Remorse');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(250078,1,48181815,100,0,1,0,1,1,'Nythus the Dreambound: 1 item from the list each kill (count INFERRED)');
UPDATE `creature_template_difficulty` SET `LootID` = 250078 WHERE `Entry` = 250078;
