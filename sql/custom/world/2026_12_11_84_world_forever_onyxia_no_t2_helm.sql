-- Onyxia (10184): the last classic tier 2 helm drop comes off. 2026_12_11_83 removed the references 30000 / 30261, but she also
-- points straight at 30260 (the same eight tier 2 helms), so the r13b test kill still dropped Judgement Crown 16955 next to a
-- Corrupted Helm. On WoW Forever live the Corrupted Helms 279031-279033 replace the tier 2 helms. Safe to run again.
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 1 AND `Item` = 30260;
