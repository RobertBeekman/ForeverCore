-- Hearts of the Lovers (65593), row 586: Isaac Pearson (185334) did not always drop his heart (190180).
-- The row came from the creature query at a 40% guess ("drop not seen in the sniffs"); his partner Avelina Lilly's heart is 100%.
-- A named quest target's quest item always drops while the quest is active.
UPDATE `creature_loot_template` SET `Chance` = 100 WHERE `Entry` = 185334 AND `Item` = 190180;
