-- Steelgrill's Depot, Dun Morogh (ox1001001, 12-08: "several gnome mechanostriders spawn in one spot at 49.1,47.9").
-- Live has six display mechanostriders in a row by Milli Featherwhistle: 267683, 267684, 267687, 267688, 276734 and 276735
-- (live sniff ironforge-1115, placed by 2026_11_15_56). Two more of ours stand among them that live does not have there:
--   9953286 Swift Green Mechanostrider 276736, from the AnoCore restore, on the exact spot of the old Swift Yellow one;
--   1236400 Icy Blue Mechanostrider Mod A 12364 (old display mount, no spawn on WoW Forever), 2 yd from the Red one.
-- Removed by guid and entry, so nothing else is touched. Safe to run again.
DELETE FROM `creature_addon` WHERE `guid` IN (9953286, 1236400);
DELETE FROM `creature` WHERE (`guid` = 9953286 AND `id` = 276736) OR (`guid` = 1236400 AND `id` = 12364);
