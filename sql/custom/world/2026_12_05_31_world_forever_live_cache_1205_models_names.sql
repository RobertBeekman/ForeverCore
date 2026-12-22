-- WoW Forever live realm: NPC models and names from Karrz's live client cache of 5 December 2026 (enUS, live build 71139).
-- The cache holds the live server's answer for each NPC Karrz met there: name, type and display(s); no faction, level or flags.
-- Only NPCs whose live display or name differs from ours and that no other kit already changes. Safe to run again.

-- 1. Models: the one display live sends for each, so probability 1.
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (1015,1018,1114,1125,1138,1352,2680,4456,4950,5683,7363,8024,8025,8324,9162,9816,10221,10375,10506,10583,10717,14566,15681,16051,244525,249493,249717);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(1015,0,138620,1,1,71139), -- Highland Raptor (was 670)
(1018,0,138621,1,1,71139), -- Highland Razormaw (was 180)
(1114,0,138622,1,1,71139), -- Jungle Thunderer (was 845)
(1125,0,138623,1,1,71139), -- Crag Boar (was 607)
(1138,0,138625,1,1,71139), -- Snow Tracker Wolf (was 604)
(1352,0,6302,1,1,71139), -- Fluffy (was 328)
(2680,0,138626,1,1,71139), -- Vilebranch Wolf Pup (was 781)
(4456,0,144461,1,1,71139), -- Fiora Longears (was 4691)
(4950,0,138631,1,1,71139), -- Spot (was 1100)
(5683,0,105304,1,1,71139), -- Corma Villard (was 3989)
(7363,0,145698,1,1,71139), -- Kum'isha the Collector (was 11653)
(8024,0,7269,1,1,71139), -- Sharpbeak's Father (was 1148)
(8025,0,7270,1,1,71139), -- Sharpbeak's Mother (was 1149)
(8324,0,119783,1,1,71139), -- Atal'ai Skeleton (was 7555)
(9162,0,143331,1,1,71139), -- Young Diemetradon (was 8510)
(9816,0,143803,1,1,71139), -- Pyroguard Emberseer (was 2172)
(10221,0,138640,1,1,71139), -- Bloodaxe Worg Pup (was 9563)
(10375,0,138614,1,1,71139), -- Spire Spiderling (was 9756)
(10506,0,143673,1,1,71139), -- Kirtonos the Herald (was 7534)
(10583,0,143568,1,1,71139), -- Gryfe (was 1233)
(10717,0,10046,1,1,71139), -- Temporal Parasite (was 37456)
(14566,0,14585,1,1,71139), -- Ancient Equine Spirit (was 23959)
(15681,0,144873,1,1,71139), -- Auctioneer O'reely (was 7993)
(16051,0,15974,1,1,71139), -- Snokh Blackspine (was 6091)
(244525,0,148858,1,1,71139), -- Hyjal Bear (was 14315)
(249493,0,144996,1,1,71139), -- Nightsaber Guardian (was 11452)
(249717,0,132032,1,1,71139); -- Flesh-Eating Lasher (was 132034)

-- 2. Sizes for the displays that had no row here (a creature whose display has no row does not load). INFERRED: the most common
--    size among the same client model's displays we have, scaled by the client's display scale (70959 CreatureDisplayInfo).
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(138620,0.655,0.915,0,71139),
(138621,0.676,0.945,0,71139),
(138622,1.088,1.1,0,71139),
(138623,0.346,0.63,0,71139),
(138625,1.095,0.912,0,71139),
(138626,1.395,1.163,0,71139),
(144461,0.383,1.5,0,71139),
(138631,1.305,1.087,0,71139),
(105304,0.208,1.5,0,71139),
(145698,0.439,1.5,0,71139),
(119783,1.0,1.5,0,71139),
(143803,0.75,1.5,0,71139),
(138640,0.96,1.2,0,71139),
(138614,1.233,0.87,0,71139),
(143673,1.0,1.5,0,71139),
(143568,0.306,1.5,0,71139),
(144873,0.306,1.5,0,71139),
(148858,1.412,2.9,0,71139),
(144996,0.35,1.5,0,71139);

-- 3. Names live uses.
UPDATE `creature_template` SET `name`='Crimson Rifleman' WHERE `entry`=11054;
UPDATE `creature_template` SET `name`='Crimson Hammersmith' WHERE `entry`=11120;
UPDATE `creature_template` SET `name`='Plague Eater' WHERE `entry`=14711;
