-- Class trainers as live WoW Forever teaches: rogue and paladin training costs, and trainer spells live no longer teaches.
-- 2026_12_11_30_world_forever_class_trainers_live.sql (2026-12-11).
--
-- Checked against live trainer lists: Efficient Games trainer records, live builds 1.60.1.70790 to 1.60.1.71346 (Nov to
-- 10 Dec 2026), 107 live class trainers. Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Changed: only the spell list and training cost are used here.
-- Every class trainer level we have already matches live. Every price matched too except the two lists below.
--
-- 1. Costs as live (list price; live prices seen at Honored are 90% and were divided by 0.9):
--    * rogue, 88 spells (four live rogue trainers agree: Marion Call, Osborne the Night Man, Kaplak, Fenthwick), e.g. Gouge 2
--      16s (ours 29s), Stealth 2 43s (ours 30s), Backstab 9 5g10s (ours 5g40s);
--    * paladin, 131 spells (Shari Stilwell and Hilda the Breaker agree; our trainer 29 is also Lord Grayson Shadowbreaker,
--      Brother Wilhelm and the other paladin trainers), e.g. Seal of Command 2 90s (ours 5s50c), Holy Shock 1 1g50s (ours
--      10s), Righteous Fury 3s (ours 30s), Devotion Aura 7 2g90s (ours 4g60s).
--    A row changes only while it still has our old price.
-- 2. Trainer spells live does not teach (taken off our trainers; characters who already know them keep them):
--    * Blessing of Salvation 1038, Greater Blessing of Salvation 25895, Blessing of Light 19977-19979, Greater Blessing of
--      Light 25890: not on any live paladin trainer, and gone from the live client spell data (build 71346). Blizzard's
--      launch notes: "Salvation, Mass Salvation, and Revoke have been removed for launch."
--    * Mage teleports and portals (3561-3567, 10059, 11416-11420) off the class trainer list (trainer 1): live teaches each
--      city's pair only at that city's portal trainer (Larimaine Purdue, Lexington Mortaim, Thuul, Birgitte Cranston ...),
--      which we already have. They came from vMaNGOS 1.12 in 2026_10_22_02.
--    * Riding 33389 / 33392: second copies of Apprentice / Journeyman Riding (no client skill data); live and we keep 33388
--      and 33391.
--    * Higher ranks live trainers never list, although every live trainer lists the other talent ranks (Mind Flay 2-6,
--      Mortal Strike 2-4, Primal Bite 2-3 ...): Lightwell 2-3 (27870, 27871), Binding Heal 1240770-1240774, Lava Burst
--      1238299 / 1238300 / 1326047, Primal Bite 1238073, Tiger's Fury 5217 (an effect spell in the live client data).
--    Left alone on purpose: Call Pet 883 and Poisons 2842 (learned by quest on live; our trainer rows are the fallback),
--    Mutilate 399956 (rank 1 of the live chain), Judgement 10321 and the pet trainer rows (they teach the live spell),
--    Slam 1310197-1310200 / Charge 1240289 / Ghost Wolf 1238640 (no client skill data in the client we serve).
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

-- 1. Costs
DROP TEMPORARY TABLE IF EXISTS `forever_class_trainer_price_1211`;
CREATE TEMPORARY TABLE `forever_class_trainer_price_1211` (`ClassSpell` INT UNSIGNED NOT NULL, `SpellId` INT UNSIGNED NOT NULL PRIMARY KEY, `OldCost` INT UNSIGNED NOT NULL, `LiveCost` INT UNSIGNED NOT NULL);
INSERT INTO `forever_class_trainer_price_1211` VALUES
(921,408,10000,9000),(921,703,1200,1100),(921,1725,4000,4500),(921,1758,1200,1100),(921,1759,4000,4500),(921,1760,10000,9000),(921,1766,800,900),(921,1767,6000,7000),
(921,1768,27000,22000),(921,1769,52000,50000),(921,1777,2900,1600),(921,1785,3000,4300),(921,1786,20000,19000),(921,1787,54000,51000),(921,1804,1800,1500),(921,1833,6000,7000),
(921,1842,10000,9000),(921,1856,4000,4500),(921,1857,27000,22000),(921,1860,20000,19000),(921,1943,3000,4300),(921,1966,1800,1500),(921,2589,800,900),(921,2590,3000,4300),
(921,2835,10000,9000),(921,2836,5000,6000),(921,2837,18000,16000),(921,3127,800,900),(921,3420,3000,4300),(921,3421,35000,44000),(921,5763,5000,6000),(921,6761,1800,1500),
(921,6762,5000,6000),(921,6774,27000,22000),(921,8621,18000,16000),(921,8623,12000,13000),(921,8624,20000,19000),(921,8629,12000,13000),(921,8631,4000,4500),(921,8632,10000,9000),
(921,8633,18000,16000),(921,8637,20000,19000),(921,8640,16000,15000),(921,8643,35000,44000),(921,8647,1200,1100),(921,8649,6000,7000),(921,8650,16000,15000),(921,8676,2900,1600),
(921,8691,16000,15000),(921,8694,18000,16000),(921,8721,16000,15000),(921,8724,6000,7000),(921,11197,31000,25000),(921,11198,50000,48000),(921,11267,27000,22000),(921,11268,35000,44000),
(921,11269,52000,50000),(921,11273,29000,23000),(921,11274,46000,45000),(921,11275,54000,51000),(921,11279,29000,23000),(921,11280,46000,45000),(921,11281,54000,51000),(921,11285,31000,25000),
(921,11286,54000,51000),(921,11289,31000,25000),(921,11290,48000,46000),(921,11293,31000,25000),(921,11294,48000,46000),(921,11297,33000,43000),(921,11299,33000,43000),(921,11300,50000,48000),
(921,11303,46000,45000),(921,11305,52000,50000),(921,11341,29000,23000),(921,11342,46000,45000),(921,11343,54000,51000),(921,11357,31000,25000),(921,11358,48000,46000),(921,11400,46000,45000),
(921,13220,12000,13000),(921,13228,20000,19000),(921,13229,33000,43000),(921,13230,50000,48000),(921,1241582,35000,44000),(921,1241584,54000,51000),(921,1328825,2900,2200),(921,1329283,5000,6000),
(19740,642,13000,11000),(19740,643,4000,3100),(19740,647,2000,1400),(19740,678,1000,800),(19740,680,9000,8000),(19740,750,20000,15000),(19740,879,4000,3100),(19740,1020,28000,23000),
(19740,1026,4000,3400),(19740,1032,20000,15000),(19740,1042,11000,9000),(19740,1044,3500,1600),(19740,1866,4000,3100),(19740,2495,14000,12000),(19740,2800,11000,9000),(19740,2812,28000,23000),
(19740,2878,5000,4800),(19740,3472,16000,13000),(19740,4987,21000,16000),(19740,5569,22000,17000),(19740,5573,3500,1600),(19740,5588,5000,4800),(19740,5589,20000,15000),(19740,5599,5000,4800),
(19740,5614,9000,8000),(19740,5615,14000,12000),(19740,5627,16000,13000),(19740,6940,24000,21000),(19740,7294,3000,1500),(19740,10278,16000,13000),(19740,10291,11000,9000),(19740,10292,28000,23000),
(19740,10293,46000,29000),(19740,10298,6000,6100),(19740,10299,14000,12000),(19740,10300,24000,21000),(19740,10301,42000,26000),(19740,10308,40000,25000),(19740,10310,28000,23000),(19740,10312,22000,17000),
(19740,10313,34000,24000),(19740,10314,46000,29000),(19740,10318,46000,29000),(19740,10322,5000,4800),(19740,10324,14000,12000),(19740,10326,34000,24000),(19740,10328,24000,21000),(19740,10329,40000,25000),
(19740,10332,34000,24000),(19740,10333,46000,29000),(19740,19742,2000,1400),(19740,19746,4000,3400),(19740,19750,4000,3100),(19740,19752,11000,9000),(19740,19834,1000,800),(19740,19835,4000,3400),
(19740,19836,12000,10000),(19740,19837,21000,16000),(19740,19838,34000,24000),(19740,19850,5000,4800),(19740,19852,13000,11000),(19740,19853,22000,17000),(19740,19854,40000,25000),(19740,19876,9000,8000),
(19740,19888,12000,10000),(19740,19891,14000,12000),(19740,19895,20000,15000),(19740,19896,34000,24000),(19740,19897,22000,17000),(19740,19898,42000,26000),(19740,19899,26000,22000),(19740,19900,46000,29000),
(19740,19939,6000,6100),(19740,19940,13000,11000),(19740,19941,21000,16000),(19740,19942,28000,23000),(19740,19943,44000,27000),(19740,20116,11000,9000),(19740,20162,1000,800),(19740,20163,6000,6100),
(19740,20164,4000,3400),(19740,20165,11000,9000),(19740,20166,16000,13000),(19740,20217,4000,3100),(19740,20288,3500,1600),(19740,20289,6000,6100),(19740,20290,13000,11000),(19740,20291,21000,16000),
(19740,20292,28000,23000),(19740,20293,44000,27000),(19740,20305,4000,3400),(19740,20306,12000,10000),(19740,20307,21000,16000),(19740,20308,34000,24000),(19740,20347,20000,15000),(19740,20348,28000,23000),
(19740,20349,46000,29000),(19740,20356,26000,22000),(19740,20357,44000,27000),(19740,20419,13000,11000),(19740,20421,21000,16000),(19740,20422,28000,23000),(19740,20423,44000,27000),(19740,20473,1000,15000),
(19740,20729,40000,25000),(19740,20772,26000,21000),(19740,20773,46000,29000),(19740,20915,550,9000),(19740,20918,1000,15000),(19740,20919,1400,23000),(19740,20920,2300,29000),(19740,20922,20000,15000),
(19740,20923,28000,23000),(19740,20924,46000,29000),(19740,20927,1400,15000),(19740,20928,2300,23000),(19740,20929,1300,22000),(19740,20930,2100,26000),(19740,24239,46000,29000),(19740,24274,34000,24000),
(19740,24275,22000,17000),(19740,25780,3000,300),(19740,25782,46000,24000),(19740,25894,46000,25000),(19740,25898,46000,29000),(19740,25916,46000,29000),(19740,25918,46000,29000),(19740,26573,4000,3100),
(19740,1311590,1400,23000),(19740,1311595,2300,29000),(19740,1311656,3500,1600);
-- ClassSpell: only trainers of that class (Pick Pocket 921 = rogue trainer, Blessing of Might 19740 = paladin trainer); Parry
-- and Plate Mail are also on warrior trainers at other (already live) prices.
DROP TEMPORARY TABLE IF EXISTS `forever_class_trainer_1211`;
CREATE TEMPORARY TABLE `forever_class_trainer_1211` (`TrainerId` INT UNSIGNED NOT NULL, `ClassSpell` INT UNSIGNED NOT NULL, PRIMARY KEY (`TrainerId`, `ClassSpell`));
INSERT IGNORE INTO `forever_class_trainer_1211` SELECT `TrainerId`, `SpellId` FROM `trainer_spell` WHERE `SpellId` IN (921, 19740);
UPDATE `trainer_spell` ts
JOIN `forever_class_trainer_price_1211` p ON p.`SpellId` = ts.`SpellId` AND p.`OldCost` = ts.`MoneyCost`
JOIN `forever_class_trainer_1211` c ON c.`TrainerId` = ts.`TrainerId` AND c.`ClassSpell` = p.`ClassSpell`
SET ts.`MoneyCost` = p.`LiveCost`;
DROP TEMPORARY TABLE `forever_class_trainer_1211`;
DROP TEMPORARY TABLE `forever_class_trainer_price_1211`;

-- 2. Spells live trainers do not teach
DELETE FROM `trainer_spell` WHERE `SpellId` IN (1038, 25895, 19977, 19978, 19979, 25890); -- Salvation, Light
DELETE FROM `trainer_spell` WHERE `TrainerId` = 1 AND `SpellId` IN (3561, 3562, 3563, 3565, 3566, 3567, 10059, 11416, 11417, 11418, 11419, 11420); -- mage city spells
DELETE FROM `trainer_spell` WHERE `SpellId` IN (33389, 33392); -- riding copies
DELETE FROM `trainer_spell` WHERE `SpellId` IN (27870, 27871, 1240770, 1240771, 1240772, 1240773, 1240774, 1238299, 1238300, 1326047, 1238073, 5217);
