-- Savage Gladiator Shoulders 277117, the piece WoW Forever adds to the set The Gladiator (item set 1), dropped from nothing.
-- On live Grizzle (9028) of the Ring of Law in Blackrock Depths drops them, 19.68%.
-- Grizzle drops one of the four items of reference 30233 each kill, all with the same chance. With the shoulders as a fifth each has
-- 20%, which is the live rate (so the other four go from 25% to 20%).
-- Source: Wowhead WoW Forever, item page 277117 (looted from Grizzle, 19.68%).
-- Only Grizzle uses reference 30233. Safe to run twice.

-- old state: no such row, undo: the DELETE
DELETE FROM `reference_loot_template` WHERE `Entry` = 30233 AND `ItemType` = 0 AND `Item` = 277117;
INSERT INTO `reference_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(30233, 0, 277117, 0, 0, 1, 1, 1, 1, 'Grizzle: Savage Gladiator Shoulders (Wowhead WoW Forever, 19.68%)');
