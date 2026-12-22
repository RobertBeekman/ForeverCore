-- Vendor goods that the live realm does not sell now.
-- 2026_12_11_64_world_forever_vendor_season_items.sql (2026-12-11).
--
-- Checked against live vendor lists: Efficient Games vendor records, build 1.60.1.71309, collected 2026-12-05 to
-- 2026-12-10, 114 vendors. Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Changed: only which items are offered is used here.
--
-- 1. Love Token 21815, Perfume Bottle 21829 and Cologne Bottle 21833: 14 innkeepers sell them only while Love is in the
--    Air (game event 8) runs (2026_10_11_19, VMaNGOS condition 440), but 30 more innkeepers sold them all year. Live
--    offers none of the three at any of the 9 innkeepers in the records. Those 30 now get the same event condition.
-- 2. Comprehension Charm 211779 and Chronoboon Displacer 212160 (Season of Discovery goods) were on 37 trade and reagent
--    vendors. Live sells neither at any of the 5 such vendors in the records (the charm is no longer a quest reward
--    either, 2026_12_03_97). Removed.
-- 3. Freshwater Snapper Bait 210410 and Demolition Explosives 211487 (Zixil 3537) and Recipe: Elixir of Coalesced Regret
--    210709 (Kzixx 3134, Zixil 3537): Season of Discovery goods, not offered on live. Removed.
-- No quest objective asks for any removed item. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT 23, v.`entry`, v.`item`, 0, 0, 12, 0, 8, 0, 0, '', 0, 0, 0, '', CONCAT('Love is in the Air only: vendor ', v.`entry`, ' item ', v.`item`)
FROM `npc_vendor` v
WHERE v.`item` IN (21815, 21829, 21833) AND v.`type` = 1
  AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`SourceTypeOrReferenceId` = 23 AND c.`SourceGroup` = v.`entry` AND c.`SourceEntry` = v.`item`);

DELETE FROM `npc_vendor` WHERE `type` = 1 AND `item` IN (211779, 212160);
DELETE FROM `npc_vendor` WHERE `type` = 1 AND `entry` = 3537 AND `item` IN (210410, 211487, 210709);
DELETE FROM `npc_vendor` WHERE `type` = 1 AND `entry` = 3134 AND `item` = 210709;
