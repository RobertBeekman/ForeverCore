-- Stalk With The Earthmother 76160 and 76156 (Boarton Shadetotem 205729, Thunder Bluff), Discord bug-report (MalformedPacket
-- 2026-12-10): 76160 could not be turned in after the 8 Windfury Cones were ground into the Pine Salve.
-- The quests came in with 2026_10_26_39 (Wowhead pages), and that import listed the items the quest hands out or uses up as
-- extra item objectives:
--   7616001 Windfury Cone 206170 x8: the cones are ground with the Mortar and Pestle 206176 into the Pine Salve 206175, so they
--           can never still be in the bags together with the salve.
--   7615601 Venture Co Disguise 206159 x1: the disguise the quest gives you to wear at the mine.
-- Live (quest pages on Wowhead and warcraft.wiki.gg) asks only for 1 Pine Salve (76160) and 5 Seaforium Mining Charges (76156);
-- the cones and the disguise are listed as provided/used items, not as things to hand in. So the objectives go, which is
-- different from Traditions of the Bluff (97485): there the item really is an objective on live and only its flag was wrong.
-- Neither quest had quest_poi rows. Added in the shape the live rows of Mulgore quests have (UiMap 1412 for the area, the
-- turn-in point on the Thunder Bluff map 1456):
--   76160 objective 0 (Pine Salve 206175, made from the cones): outlines of the three Windfury Cone 403105 groups
--         (sniff spawns 21202193-21202212): north of the bluffs, by the Red Rocks road, west of the bluffs.
--   76156 objective 0 (Seaforium Mining Charge 206157): around the Blasting Supplies 403041 (sniff spawn 21202192).
--   turn-in: Boarton Shadetotem's spawn (-1308, 105).
-- Safe to run again.
DELETE FROM `quest_objectives` WHERE `ID` IN (7616001, 7615601);

DELETE FROM `quest_poi` WHERE `QuestID` IN (76160, 76156);
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (76160, 76156);
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`,
    `Flags`, `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(76160, 0, 0, 0, 7616000, 206175, 1, 1412, 0, 1, 0, 0, 0, 0, 0, 0),
(76160, 1, 1, 0, 7616000, 206175, 1, 1412, 0, 1, 0, 0, 0, 0, 0, 0),
(76160, 2, 2, 0, 7616000, 206175, 1, 1412, 0, 1, 0, 0, 0, 0, 0, 0),
(76160, 0, 3, -1, 0, 0, 1, 1456, 0, 1, 0, 0, 0, 0, 0, 0),
(76156, 0, 0, 0, 7615600, 206157, 1, 1412, 0, 1, 0, 0, 0, 0, 0, 0),
(76156, 0, 1, -1, 0, 0, 1, 1456, 0, 1, 0, 0, 0, 0, 0, 0);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(76160, 0, 0, -746, 173, 38, 0),
(76160, 0, 1, -716, 141, 38, 0),
(76160, 0, 2, -652, 88, 38, 0),
(76160, 0, 3, -556, 46, 38, 0),
(76160, 0, 4, -534, 56, 38, 0),
(76160, 0, 5, -510, 87, 38, 0),
(76160, 0, 6, -662, 227, 38, 0),
(76160, 0, 7, -720, 201, 38, 0),
(76160, 1, 0, -841, -775, 7, 0),
(76160, 1, 1, -774, -887, 7, 0),
(76160, 1, 2, -827, -740, 7, 0),
(76160, 2, 0, -1076, 430, 20, 0),
(76160, 2, 1, -1022, 471, 20, 0),
(76160, 2, 2, -1068, 477, 20, 0),
(76160, 3, 0, -1308, 105, 131, 0),
(76156, 0, 0, -1538, -1046, 148, 0),
(76156, 0, 1, -1478, -1046, 148, 0),
(76156, 0, 2, -1478, -986, 148, 0),
(76156, 0, 3, -1538, -986, 148, 0),
(76156, 1, 0, -1308, 105, 131, 0);
