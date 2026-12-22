-- Pet drop rates from the Wowhead Forever NPC pages (the % column of each loot list). The rows set by the earlier item page
-- guesses (45 %, 45 %, 0.675 %, 2.44 %, 2.94 %) are replaced by the Wowhead values. Immolatus (Minfernal) and Spell Eater
-- (Tiny Azure Whelpling) had no row, so they are added.

UPDATE `creature_loot_template` SET `Chance` = 89, `Comment` = 'Sewer Beast: Baby Crocolisk (Wowhead Forever 116/130)' WHERE `Entry` = 3581 AND `ItemType` = 0 AND `Item` = 282047;
UPDATE `creature_loot_template` SET `Chance` = 21, `Comment` = 'Lord Condar: Shaking Egg (Wowhead Forever 62/295)' WHERE `Entry` = 14268 AND `ItemType` = 0 AND `Item` = 282637;
UPDATE `creature_loot_template` SET `Chance` = 34, `Comment` = 'Strider Clutchmother: Tallstrider Hatchling (Wowhead Forever 75/219)' WHERE `Entry` = 2172 AND `ItemType` = 0 AND `Item` = 284176;
UPDATE `creature_loot_template` SET `Chance` = 3, `Comment` = 'Cobalt Whelp: Tiny Azure Whelpling (Wowhead Forever 29/1061)' WHERE `Entry` = 10659 AND `ItemType` = 0 AND `Item` = 268503;
UPDATE `creature_loot_template` SET `Chance` = 0.8, `Comment` = 'Cobalt Broodling: Tiny Azure Whelpling (Wowhead Forever 9/1089)' WHERE `Entry` = 10660 AND `ItemType` = 0 AND `Item` = 268503;

INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(7137, 0, 284214, 29, 0, 1, 0, 1, 1, 'Immolatus: Minfernal (Wowhead Forever 4/14)'),
(10661, 0, 268503, 1.6, 0, 1, 0, 1, 1, 'Spell Eater: Tiny Azure Whelpling (Wowhead Forever 8/498)');
