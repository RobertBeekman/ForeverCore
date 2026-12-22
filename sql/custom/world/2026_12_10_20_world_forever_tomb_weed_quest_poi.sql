-- Tomb Weed (99142, Junior Apothecary Holland 10665, Tirisfal Glades): the quest log map showed nothing (Discord bug-report,
-- Gohaun 2026-12-10 "Quest - Undead Pally - Tomb Weed": "isn't providing any insight on the map on where to search").
-- The quest came from the 1 Oct sniff without any quest_poi rows. Added in the shape the live rows of the quests next door have
-- (Rear Guard Patrol 356: UiMap 1420, objective area Flags 1, turn-in point at the ender):
--   turn-in: Junior Apothecary Holland's spawn (2366, 438)
--   objective 0 (479437, Tomb Weed 286204): the outline of the 17 live Tomb Weed nodes (694732, 2026_10_03_00 sniff spawns
--   21201549-21201565), the graveyard by the Agamand Mills road.
-- Safe to run again.
DELETE FROM `quest_poi` WHERE `QuestID` = 99142;
DELETE FROM `quest_poi_points` WHERE `QuestID` = 99142;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`,
    `Flags`, `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(99142, 0, 0, -1, 0, 0, 0, 1420, 0, 0, 0, 0, 0, 0, 0, 0),
(99142, 0, 1, 0, 479437, 286204, 0, 1420, 0, 1, 0, 0, 0, 0, 0, 0);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(99142, 0, 0, 2366, 438, 33, 0),
(99142, 1, 0, 1948, -447, 35, 0),
(99142, 1, 1, 1983, -480, 35, 0),
(99142, 1, 2, 2037, -487, 41, 0),
(99142, 1, 3, 2062, -396, 37, 0),
(99142, 1, 4, 2053, -354, 35, 0),
(99142, 1, 5, 1977, -331, 36, 0),
(99142, 1, 6, 1950, -350, 35, 0);
