-- WoW Forever client 1.60.1.71346 (Battle.net update seen 9 December 2026 04:41 UTC, all regions, still queued, buildConfig c92e9262).
-- The game data tracker shows only table rows that changed against 71309 (spells, talents, items, maps, encounters: live changes baked
-- into the client files), no table added or removed.
-- Realm 70 stays on gamebuild 70707. A 71346 client sees and joins it when bnetserver.conf and worldserver.conf have 71346 in
-- Realm.AlsoAcceptBuilds (the repack's start script writes it from repack\client-builds.txt); this row lets bnetserver and worldserver
-- accept that client. 71346 clients get the 70790 numbering (Classic.Build70790.FirstBuild = 70790 covers every later build) until a
-- 71346 change is known.
-- No auth key is known for 71346: keep Network.SkipBuildAuthKeyCheck = 1 in worldserver.conf.
-- Every older build stays accepted. bnetserver and worldserver read build_info only at startup: restart both once after this update.
-- Safe to run again.
DELETE FROM `build_info` WHERE `build`=71346;
INSERT INTO `build_info` (`build`,`majorVersion`,`minorVersion`,`bugfixVersion`,`hotfixVersion`) VALUES
(71346,1,60,1,NULL);
