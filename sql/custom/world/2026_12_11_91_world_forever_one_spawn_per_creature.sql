-- Spawn check against live WoW Forever, part 2: one creature standing as two or more.
-- Live = EG Link (CC BY 4.0) creature, kill and cache records for every Forever build up to 71346.
-- A. Riverglades live capture of 2 Dec (2026_12_02_20): live gives a respawned creature a new guid, so the same spawn seen twice
--    went in twice on exactly the same spot. 14 copies out: Chogg'Zac (named elite, 4 on one spot, and
--    Riverglades V3 2026_11_30_88 already has her 4 yards away as 987600001, which stays), Empowered Brute, Twilight
--    Neophyte, Twilight Ritualist, Twilight Worg. One stays on each spot (for Chogg'Zac, the V3 one).
-- B. Named one-of-a-kind NPCs that stood 2-5 times within 80 yards (each Wowhead pin became a spawn, or a beta sniff caught the
--    same NPC at two points of its walk): Chub'chob, Shinyfinder Narf, Scoutmaster Vargas, Walther Whiteford, Avala, Skonk,
--    Johun "Punchy" Dillas, Brie, Noruu, Grimroot, Brashann Grimdark, Ghansurok and the Nightclaw Druids Falleeah Gustrunner,
--    Kaena Swiftpaw and Beyaa Gustbellow (Zephras Isle). One stays: the one nearest the live sightings where live has them,
--    else the one that walks a path, else the lowest guid.
-- Each row goes only while that guid still holds that creature. Safe to run again.
DROP TEMPORARY TABLE IF EXISTS `spawncheck_drop`;
CREATE TEMPORARY TABLE `spawncheck_drop` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL);
INSERT INTO `spawncheck_drop` (`guid`,`id`) VALUES
(48169091,256899),
(48169092,256899),
(48169093,256899),
(48169157,261711),
(48169162,261711),
(48169163,261711),
(48169166,261711),
(48169168,261711),
(48169080,256798),
(48169170,262169),
(48169173,262169),
(48169116,257017),
(48169117,257017),
(48169090,256899),
(25705901,257059),
(21200081,248362),
(26021100,260211),
(27562601,275626),
(27600901,276009),
(27600902,276009),
(27600903,276009),
(27600904,276009),
(47610002,217300),
(24923401,249234),
(25577301,255773),
(25577302,255773),
(25890801,258908),
(26433301,264333),
(26433302,264333),
(47600210,260440),
(47600208,260440),
(47600211,264867),
(47600212,264867),
(21101640,258135),
(21101646,258253),
(21101652,258279);
DELETE a FROM `creature_addon` a JOIN `spawncheck_drop` d ON d.`guid`=a.`guid` JOIN `creature` c ON c.`guid`=d.`guid` AND c.`id`=d.`id`;
DELETE s FROM `spawn_group` s JOIN `spawncheck_drop` d ON d.`guid`=s.`spawnId` AND s.`spawnType`=0 JOIN `creature` c ON c.`guid`=d.`guid` AND c.`id`=d.`id`;
DELETE c FROM `creature` c JOIN `spawncheck_drop` d ON d.`guid`=c.`guid` AND d.`id`=c.`id`;
DROP TEMPORARY TABLE `spawncheck_drop`;
