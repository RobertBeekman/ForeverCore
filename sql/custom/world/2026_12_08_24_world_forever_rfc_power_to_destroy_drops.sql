-- The Power to Destroy... 5725 (Ragefire Chasm): Spells of Shadow 14395 and Incantations from the Nether 14396 from Searing Blade
-- Cultist 11322 and Warlock 11324 (Discord 12-08 _barselon_: the incantations never drop). 2026_10_24_10 gave them the VMaNGOS 5%.
-- Wowhead Forever counts every kill, quest or not: 14396 drops on 2475 of 43063 Cultist and 952 of 13936 Warlock kills, 14395 on
-- 2584 / 931, so live is above 5% even if every killer had the quest. Taragaman's Heart 14540 (Taragaman 11520, the other RFC quest
-- drop, 100% for quest holders) drops on 4206 of 7776 kills, so about 54% of RFC killers hold a quest: live rate = count / outof / 0.54.
-- Safe to run again.
UPDATE `creature_loot_template` SET `Chance` = 10.6 WHERE `Entry` = 11322 AND `Item` = 14396 AND `QuestRequired` = 1;
UPDATE `creature_loot_template` SET `Chance` = 11.1 WHERE `Entry` = 11322 AND `Item` = 14395 AND `QuestRequired` = 1;
UPDATE `creature_loot_template` SET `Chance` = 12.6 WHERE `Entry` = 11324 AND `Item` = 14396 AND `QuestRequired` = 1;
UPDATE `creature_loot_template` SET `Chance` = 12.4 WHERE `Entry` = 11324 AND `Item` = 14395 AND `QuestRequired` = 1;
