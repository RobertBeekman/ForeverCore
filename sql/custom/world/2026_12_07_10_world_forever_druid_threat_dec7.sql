-- WoW Forever class tuning of 7 December 2026 (Blizzard hotfix notes), bear threat. These multipliers are the server's own (spell_threat),
-- live sends no client record for them:
--   Maul 1.75 -> 1.2 (row of rank 1 6807, every rank reads it through the rank chain; 1.75 came from 2026_10_25_35);
--   Lacerate weapon hit 414647 3.3333 -> 1.5; Lacerate bleed ranks 1328617, 1328616, 414644, 1235826, 1235827 3.3333 -> 2.3 (2026_11_19_23);
--   Primal Bite 407995, 1238069, 1238070 and rank 4 1238073 3 -> 2.1 (2026_11_19_25; rank 4 read rank 1's row through the chain).
-- Runs after those files. Safe to run again.
DELETE FROM `spell_threat` WHERE `entry` IN (6807, 414647, 1328617, 1328616, 414644, 1235826, 1235827, 407995, 1238069, 1238070, 1238073);
INSERT INTO `spell_threat` (`entry`, `flatMod`, `pctMod`, `apPctMod`) VALUES
(6807, 0, 1.2, 0),
(414647, 0, 1.5, 0),
(1328617, 0, 2.3, 0),
(1328616, 0, 2.3, 0),
(414644, 0, 2.3, 0),
(1235826, 0, 2.3, 0),
(1235827, 0, 2.3, 0),
(407995, 0, 2.1, 0),
(1238069, 0, 2.1, 0),
(1238070, 0, 2.1, 0),
(1238073, 0, 2.1, 0);
