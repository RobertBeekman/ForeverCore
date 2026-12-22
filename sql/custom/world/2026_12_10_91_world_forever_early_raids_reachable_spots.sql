-- WoW Forever early raids r2 (dev run of 2026_12_10_90): seven boss spots moved onto ground that is walked to from the entrance.
-- The PC's offline navmesh connectivity check (every tile loaded) found Bandalar on a lake bed about 8 yd under the surface,
-- Ancient of Decay on a 7-polygon patch cut off from the rest, Sonya Darkhallow's platform 258 yd below the crypt with no path,
-- and Sylvestris / Stormwraith / Anara Chillwind / Elder Minderel reachable only by swimming. Each now stands on the nearest
-- spot that check found connected on foot (spots still INFERRED: live may use a drop, lift or teleport for the Vault of Chains).
UPDATE `creature` SET `position_x` = -4740.8, `position_y` = 4716.5, `position_z` = 1068.4 WHERE `guid` = 48181000 AND `id` = 8387000; -- Bandalar, lake shore
UPDATE `creature` SET `position_x` = -4999.7, `position_y` = 4279.5, `position_z` = 1134.6 WHERE `guid` = 48181003 AND `id` = 8387003; -- Sylvestris Dusksong
UPDATE `creature` SET `position_x` = -4999.7, `position_y` = 4283.0, `position_z` = 1134.6 WHERE `guid` = 48181004 AND `id` = 8387004; -- Stormwraith, beside her
UPDATE `creature` SET `position_x` = -4880.5, `position_y` = 4338.9, `position_z` = 1126.6 WHERE `guid` = 48181005 AND `id` = 8387005; -- Anara Chillwind
UPDATE `creature` SET `position_x` = -5258.7, `position_y` = 4301.1, `position_z` = 1160.8 WHERE `guid` = 48181006 AND `id` = 8387006; -- Elder Minderel
UPDATE `creature` SET `position_x` = -4793.6, `position_y` = 4627.5, `position_z` = 1075.6 WHERE `guid` = 48181008 AND `id` = 8387008; -- Ancient of Decay, above the hollow
UPDATE `creature` SET `position_x` = 1006.9, `position_y` = -457.9, `position_z` = 524.7 WHERE `guid` = 48181024 AND `id` = 8387026; -- Sonya Darkhallow, crypt level over the Vault of Chains
