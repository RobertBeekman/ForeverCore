-- Hyjal Summit early raid: The Wild King (stand-in 8387015, encounter 3349) gets his first known drop.
-- Item 278488 "Thaloruun, Crown of the Wild King" appeared in the live hotfix cache (11 Dec); the boss is matched by the item's
-- name only (INFERRED). Drop chance 25% is a GUESS (no loot data yet); his gold stays as before.
-- Convoke the Spirits (1269047) is NOT added: it summons Wild Spirits (creature 256654) whose own spells and behaviour we do not
-- have, so it would be an invented mechanic. Safe to run again.
DELETE FROM `creature_loot_template` WHERE `Entry` = 8387015 AND `ItemType` = 0 AND `Item` = 278488;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387015,0,278488,25,0,1,0,1,1,'The Wild King: Thaloruun, Crown of the Wild King (chance INFERRED)');
UPDATE `creature_template_difficulty` SET `LootID` = 8387015 WHERE `Entry` = 8387015 AND `DifficultyID` = 0;
