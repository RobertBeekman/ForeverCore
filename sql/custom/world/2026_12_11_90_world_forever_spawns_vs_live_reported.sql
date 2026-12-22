-- Odd spawns players reported on 11 Dec (Discord #general), checked against live WoW Forever.
-- Live = EG Link (CC BY 4.0) creature, kill and cache records for all Forever builds up to 71346, plus the
-- client creature cache. Safe to run again: every row is matched by guid and entry.
--
-- 1. Earth elementals at and around Fargodeep Mine (Elwynn): Rumbler 248463. On live it only shows up with Nimsy
--    (her spell 1246059 calls it below 60% health): every live sighting is at the mine mouth next to her, and it is
--    a small elemental (live cache display 9587 at scale 0.5). 16 standing spawns (920095079-920095094) came in with
--    the 29 Nov Everlake import from Wowhead pins (5 on the hill over Fargodeep, 11 on the slopes by Jasperlode Mine).
--    The standing spawns go; Nimsy still calls Rumblers in her fight. Scale set to live.
-- 2. Two level 6 elite Nimsys side by side in Fargodeep Mine: live has one Nimsy (named quest boss). Keep 24846400,
--    remove 24846401 (23 yards away).
-- 3. Three big Cirrusfly Queens on Zephras Isle (map 2991): the queen 21100464 walks a path (sniff 70124); spawns
--    43000162/163/165 (October Azeroth sniff import, 70338) are the same queen caught at other points of that walk.
--    Live kills of the queen all fall around that one path. Remove the three copies.
-- 4. Roaming world boss in Duskwood: Emeriss (with Ysondre, Lethon and Taerar, event 66 "Dragons of Nightmare
--    Spawn", which was always on). The Emerald Dragons are not on live WoW Forever yet: no live sighting at all, and
--    no Blizzard announcement. Event 66 is switched off the same way as the other unreleased events (start = end =
--    2037-12-30). Spawns stay, so turning the event back on is one line.
-- Not changed: Harvest Golem V000-A 212252 near Sentinel Hill IS live (live cache: elite, 40x health, Spawn Defensive;
-- kill target of quest 84213). It stays as it is.

-- 1. Rumbler: standing spawns out, live scale
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 920095079 AND 920095094
  AND `guid` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid` BETWEEN 920095079 AND 920095094 AND `id`=248463) AS t);
DELETE FROM `creature` WHERE `guid` BETWEEN 920095079 AND 920095094 AND `id`=248463;
UPDATE `creature_template_model` SET `DisplayScale`=0.5 WHERE `CreatureID`=248463 AND `CreatureDisplayID`=9587;

-- 2. Nimsy: one spawn
DELETE FROM `creature_addon` WHERE `guid`=24846401
  AND `guid` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid`=24846401 AND `id`=248464) AS t);
DELETE FROM `creature` WHERE `guid`=24846401 AND `id`=248464;

-- 3. Cirrusfly Queen: one queen on her path
DELETE FROM `spawn_group` WHERE `spawnType`=0 AND `spawnId` IN (43000162,43000163,43000165)
  AND `spawnId` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid` IN (43000162,43000163,43000165) AND `id`=251404) AS t);
DELETE FROM `creature_addon` WHERE `guid` IN (43000162,43000163,43000165)
  AND `guid` IN (SELECT `guid` FROM (SELECT `guid` FROM `creature` WHERE `guid` IN (43000162,43000163,43000165) AND `id`=251404) AS t);
DELETE FROM `creature` WHERE `guid` IN (43000162,43000163,43000165) AND `id`=251404;

-- 4. Emerald Dragons not on live yet
UPDATE `game_event` SET `start_time`='2037-12-30 00:00:00', `end_time`='2037-12-30 00:00:00' WHERE `eventEntry`=66;
