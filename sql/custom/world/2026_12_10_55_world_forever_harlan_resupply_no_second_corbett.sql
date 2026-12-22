-- WoW Forever: Harlan Needs a Resupply (333) turn-in played the Schneiders' lines twice (Aithien, Discord 12-11).
-- Corbett Schneider 1433 is spawned at the shop door since 2026_12_01_46 (live capture 12-01: he stands there and walks his
-- errand on his own; his spawn script 143300 has Rema and him talk, then walks path 11465). The VMaNGOS turn-in script
-- (Rema's reward event -> actionlist 950000010) still summoned a SECOND Corbett on every turn-in: that one ran the same spawn
-- script (Rema talk 0, Corbett talk 0, walk), on top of the actionlist's own lines (Rema 1, Corbett 10), and walked the errand
-- next to the standing one. The summon goes; the turn-in keeps one exchange (Rema, then the Corbett at the door).
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000010 AND `source_type`=9 AND `id`=0 AND `action_type`=12 AND `action_param1`=1433;
