-- Quest 3381 "A Meeting with the Master" can be handed in again and again at Sanath Lim-yo 8395 (Discord bug-reports, 2026-12-06).
-- 3381 is an old quest that is not in WoW Forever: Questie's Forever data and the live quest givers have Sanath give 3503 "Meeting
-- with the Master" and take 3503 and 8250 "Magecraft" only. Our world still had him give and take 3381 as well. Safe to run again.
DELETE FROM `creature_queststarter` WHERE `id` = 8395 AND `quest` = 3381;
DELETE FROM `creature_questender` WHERE `id` = 8395 AND `quest` = 3381;
