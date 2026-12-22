-- The three pieces of the set Rider of the Plaguelands (item set 2130) dropped from nothing. On live three rare death knights of the
-- Eastern Plaguelands drop them:
--   Horseman's Unyielding Shroud 284100: Baron Bloodbane 10819, 10.00%
--   Blade of Senseless Slaughter 284101: Duke Ragereaver 10820, 33.33% (3 of 9 kills)
--   Signet of the Soulless Rider 284102: Death Knight Soulbearer 10818, 27.27%
-- Baron Bloodbane has a loot table. Duke Ragereaver and Death Knight Soulbearer have none (loot id 0). The Soulbearer was in no place at
-- all and still had his level 43 of Cataclysm: on live he is a level 60 rare elite in the middle of Northdale.
-- Source: Wowhead WoW Forever, item pages 284100, 284101 and 284102 (drop chances) and the undead NPC list (level and type of 10818);
-- Warcraft Wiki, Death Knight Soulbearer ("middle of Northdale", 65.6 25.8 on the Cataclysm map, in the game on Forever).
-- Not from a capture: the exact spot (the wiki's place, with the height of our map) and the respawn time (that of the two other knights).
-- Safe to run twice.

-- old state: no such rows
DELETE FROM `creature_loot_template` WHERE (`Entry` = 10819 AND `ItemType` = 0 AND `Item` = 284100)
  OR (`Entry` = 10820 AND `ItemType` = 0 AND `Item` = 284101) OR (`Entry` = 10818 AND `ItemType` = 0 AND `Item` = 284102);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(10819, 0, 284100, 10, 0, 1, 0, 1, 1, 'Baron Bloodbane: Horseman''s Unyielding Shroud (Wowhead WoW Forever rate)'),
(10820, 0, 284101, 33.33, 0, 1, 0, 1, 1, 'Duke Ragereaver: Blade of Senseless Slaughter (Wowhead WoW Forever rate)'),
(10818, 0, 284102, 27.27, 0, 1, 0, 1, 1, 'Death Knight Soulbearer: Signet of the Soulless Rider (Wowhead WoW Forever rate)');

-- old state: loot id 0
UPDATE `creature_template_difficulty` SET `LootID` = `Entry` WHERE `Entry` IN (10818, 10820) AND `DifficultyID` = 0 AND `LootID` = 0;

-- Death Knight Soulbearer: level 60 (old 43), rare elite (old 4, rare)
UPDATE `creature_classic_level` SET `level_min` = 60, `level_max` = 60 WHERE `entry` = 10818 AND `level_min` = 43 AND `level_max` = 43;
UPDATE `creature_template` SET `Classification` = 2 WHERE `entry` = 10818 AND `Classification` = 4;

-- old state: no spawn
DELETE FROM `creature` WHERE `guid` = 920121120 AND `id` = 10818;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`,
  `wander_distance`, `MovementType`, `VerifiedBuild`) VALUES
(920121120, 10818, 0, '0', -1, 3011, -4932, 102.42, 0, 18000, 5, 1, 0);

-- UNDO (all of this file):
-- DELETE FROM `creature` WHERE `guid` = 920121120 AND `id` = 10818;
-- DELETE FROM `creature_loot_template` WHERE (`Entry` = 10819 AND `ItemType` = 0 AND `Item` = 284100)
--   OR (`Entry` = 10820 AND `ItemType` = 0 AND `Item` = 284101) OR (`Entry` = 10818 AND `ItemType` = 0 AND `Item` = 284102);
-- UPDATE `creature_template_difficulty` SET `LootID` = 0 WHERE `Entry` IN (10818, 10820) AND `DifficultyID` = 0 AND `LootID` = `Entry`;
-- UPDATE `creature_classic_level` SET `level_min` = 43, `level_max` = 43 WHERE `entry` = 10818 AND `level_min` = 60 AND `level_max` = 60;
-- UPDATE `creature_template` SET `Classification` = 4 WHERE `entry` = 10818 AND `Classification` = 2;
