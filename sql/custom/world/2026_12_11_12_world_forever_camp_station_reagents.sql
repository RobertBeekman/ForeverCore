-- Two of the level 300 camp stations could not be made: their blueprints drop, but a reagent of each dropped from nothing.
--   Undeath Engine 273130 (Sewing Machine, leatherworking, spell 1263079): Vectus 10432 in Scholomance, 87.63%
--   Bottled Screams 273131 (Loom, tailoring, spell 1263080): Baroness Anastari 10436 in Stratholme, 81.26% (7,457 of 9,177 kills)
-- The third of the kind, Golem Heart 273127 for the Master Forge, is in already (Golem Lord Argelmach).
-- The Forever sets of leatherworking and tailoring (Grovekeeper, Manaflare and so on) can only be made at these two stations.
-- Source: Wowhead WoW Forever, item pages 273130 and 273131. Safe to run twice.

-- old state: no such rows, undo: the DELETE
DELETE FROM `creature_loot_template` WHERE `ItemType` = 0 AND ((`Entry` = 10432 AND `Item` = 273130) OR (`Entry` = 10436 AND `Item` = 273131));
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(10432, 0, 273130, 87.63, 0, 1, 0, 1, 1, 'Vectus: Undeath Engine (Wowhead WoW Forever rate)'),
(10436, 0, 273131, 81.26, 0, 1, 0, 1, 1, 'Baroness Anastari: Bottled Screams (Wowhead WoW Forever rate)');
