-- Trainer prices as live asks them: warrior spells and the priest Starshards ranks.
-- 2026_12_11_65_world_forever_trainer_prices_live.sql (2026-12-11).
--
-- Checked against live trainer lists: Efficient Games trainer records, build 1.60.1.71309, collected 2026-12-05 to
-- 2026-12-10, 35 trainers. Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Changed: only the training cost is used here.
-- Every trainer price we have matched live except these 93 spells:
-- * warrior (two live warrior trainers, Christoph Walker and Wu Shen, agree to the copper): many ranks cost less on live
--   (Mortal Strike rank 2-4 cost 33s / 40s / 49s on live, ours 20s / 28s / 31s; Rend 2 34s ours 40s ...);
-- * priest Starshards 19296-19305 (three live priest trainers agree): 30s to 4g 90s on live, ours 1s to 22s;
-- * Enchant Chest - Greater Stamina 13640 (Hgarth): 27s on live, ours 28s; Black Mageweave Shoulders 12074 (Daryl
--   Stack): 54s at Honored on live (60s list), ours 24s.
-- Live prices seen at Honored are 90% of the list price (Trinity::Reputation::PriceFactor, matches live), so those
-- were divided by 0.9 to get the list price (all come out as round numbers).
-- Changes a row only while it still has our old price. Never edit this file once it is deployed: a later fix is a
-- new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `forever_trainer_price_1211`;
CREATE TEMPORARY TABLE `forever_trainer_price_1211` (`SpellId` INT UNSIGNED NOT NULL PRIMARY KEY, `OldCost` INT UNSIGNED NOT NULL, `LiveCost` INT UNSIGNED NOT NULL);
INSERT INTO `forever_trainer_price_1211` VALUES
(72,1000,900),
(285,2000,1500),
(674,4000,3400),
(676,3000,3200),
(694,2000,1500),
(750,22000,23000),
(845,4000,3400),
(1160,1500,1100),
(1161,10000,7600),
(1608,8000,6400),
(1671,14000,13000),
(1672,54000,39000),
(1719,42000,36000),
(2565,2000,1500),
(2687,600,700),
(5242,1000,900),
(5246,6000,5500), -- Intimidating Shout
(5308,8000,6400),
(6178,10000,7600),
(6190,8000,6400),
(6192,6000,5500),
(6546,600,700), -- Rend
(6547,4000,3400), -- Rend
(6552,20000,19000),
(6554,60000,48000),
(6572,1500,1100), -- Revenge
(6574,8000,6400), -- Revenge
(7372,14000,13000),
(7373,56000,40000),
(7379,16000,14000), -- Revenge
(7384,1000,900), -- Overpower
(7400,10000,7600),
(7405,6000,5500),
(8198,3000,3200),
(8205,20000,19000),
(8380,16000,14000),
(8820,20000,19000),
(11549,14000,13000),
(11550,32000,30000),
(11551,54000,39000),
(11554,16000,14000),
(11555,34000,31000),
(11556,56000,40000),
(11564,14000,13000),
(11565,22000,23000),
(11566,40000,33000),
(11567,58000,42000),
(11572,22000,23000), -- Rend
(11573,42000,36000), -- Rend
(11574,62000,49000),
(11578,36000,32000),
(11580,40000,33000),
(11581,60000,48000),
(11584,34000,31000), -- Overpower
(11585,62000,49000), -- Overpower
(11596,36000,32000),
(11597,60000,48000),
(11600,34000,31000), -- Revenge
(11601,56000,40000), -- Revenge
(11604,36000,32000),
(11605,56000,40000),
(11608,22000,23000),
(11609,42000,36000),
(12074,2400,6000),
(13640,2800,2700),
(19296,100,3000),
(19299,300,10000),
(19302,600,16000),
(19303,1100,27000),
(19304,1500,36000),
(19305,2200,49000),
(20230,4000,3400),
(20559,36000,32000),
(20560,58000,42000),
(20569,62000,49000),
(20616,32000,30000),
(20617,54000,39000),
(20658,14000,13000),
(20660,22000,23000),
(20661,40000,33000),
(20662,58000,42000),
(21551,2000,33000),
(21552,2800,40000),
(21553,3100,49000),
(23892,2000,33000),
(23893,2800,40000),
(23894,3100,49000),
(23923,2000,33000),
(23924,2800,40000),
(23925,3100,49000),
(402927,4000,3400), -- Victory Rush
(1240193,4000,3400),
(1310185,1500,1100);
UPDATE `trainer_spell` t JOIN `forever_trainer_price_1211` p ON p.`SpellId` = t.`SpellId`
SET t.`MoneyCost` = p.`LiveCost` WHERE t.`MoneyCost` = p.`OldCost`;
DROP TEMPORARY TABLE `forever_trainer_price_1211`;
