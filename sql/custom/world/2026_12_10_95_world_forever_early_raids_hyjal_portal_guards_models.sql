-- Hyjal Summit portal guards (280917 / 280918, world 2026_12_10_94): the six live displays had no creature_model_info, so the
-- guards could not spawn ("invalid model"). The sniff's BoundingRadius came out broken, so the values are those of the same
-- client models elsewhere in our world (CreatureDisplayInfo.ModelID 7300 = 0.306 / 1.5 on 40+ rows, 7369 = 0.389 / 1.5).
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (142446,142447,142448,142449,142453,142454);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(142446,0.306,1.5,0,71346),
(142447,0.306,1.5,0,71346),
(142448,0.306,1.5,0,71346),
(142449,0.306,1.5,0,71346),
(142453,0.389,1.5,0,71346),
(142454,0.306,1.5,0,71346);
