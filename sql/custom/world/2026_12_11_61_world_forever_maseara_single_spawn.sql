-- WoW Forever: Maseara Autumnmoon 221269 (Forest Song, Ashenvale; quests 98417/98418) stood twice on the dev realm, 0.6 yd
-- apart: guid 22126900 (2026_11_21_71, her own kit) and guid 920010000 (2026_11_21_90, Everlake import, which only spawns a
-- creature that has no spawn yet, so it added her when it ran before _71). Keep 22126900, drop the Everlake copy.
-- Safe to run again; does nothing where only one of them exists.
DELETE FROM `creature_addon` WHERE `guid`=920010000 AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid`=22126900 AND c.`id`=221269);
DELETE c1 FROM `creature` c1 JOIN `creature` c2 ON c2.`guid`=22126900 AND c2.`id`=221269 WHERE c1.`guid`=920010000 AND c1.`id`=221269;
