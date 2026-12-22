-- Hyjal Summit / Barrow Deeps early raids: eight stand-in bosses take their live creature ids. The ids come from ForeverDB
-- (forever-db, GPL-3.0; Data from ForeverDB.net): each id's client loot list matches the boss's own items (Bandalar's Grasp,
-- Old Gloomlurker Eye, Gharalis' Nightmare, the Corrupted Dreadspinner / Tangleclaw Shards, the rot items of the Ancient of Decay,
-- also DBM's 250076) or the tier tokens our boss gives (Tracker Stillwind 279040-279042, Kathris 279028-279030).
-- Everything else stays the stand-in: same spawn, template values, SmartAI, stats, loot. The instance script lists the new ids.
-- Bandalar 8387000 -> 249790; Old Gloomlurker 8387001 -> 250070; Tracker Stillwind 8387007 -> 250074; Ancient of Decay 8387008 -> 250076; Gharalis the Abyssal 8387009 -> 250075; Kathris the Haunted 8387010 -> 250077; Khalith the Dreadspinner 8387021 -> 259902; Elder Tangleclaw 8387022 -> 259904

DELETE FROM `creature_template` WHERE `entry` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `creature_classic_level` WHERE `entry` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `creature_classic_stats` WHERE `entry` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (249790,250070,250074,250076,250075,250077,259902,259904);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (249790,250070,250074,250076,250075,250077,259902,259904);

-- Bandalar
UPDATE `creature_template` SET `entry` = 249790 WHERE `entry` = 8387000;
UPDATE `creature_template_difficulty` SET `Entry` = 249790, `LootID` = IF(`LootID` = 8387000, 249790, `LootID`) WHERE `Entry` = 8387000;
UPDATE `creature_template_model` SET `CreatureID` = 249790 WHERE `CreatureID` = 8387000;
UPDATE `creature_classic_level` SET `entry` = 249790 WHERE `entry` = 8387000;
UPDATE `creature_classic_stats` SET `entry` = 249790 WHERE `entry` = 8387000;
UPDATE `smart_scripts` SET `entryorguid` = 249790 WHERE `source_type` = 0 AND `entryorguid` = 8387000;
UPDATE `creature_loot_template` SET `Entry` = 249790 WHERE `Entry` = 8387000;
UPDATE `creature` SET `id` = 249790 WHERE `id` = 8387000 AND `guid` BETWEEN 48181000 AND 48181099;

-- Old Gloomlurker
UPDATE `creature_template` SET `entry` = 250070 WHERE `entry` = 8387001;
UPDATE `creature_template_difficulty` SET `Entry` = 250070, `LootID` = IF(`LootID` = 8387001, 250070, `LootID`) WHERE `Entry` = 8387001;
UPDATE `creature_template_model` SET `CreatureID` = 250070 WHERE `CreatureID` = 8387001;
UPDATE `creature_classic_level` SET `entry` = 250070 WHERE `entry` = 8387001;
UPDATE `creature_classic_stats` SET `entry` = 250070 WHERE `entry` = 8387001;
UPDATE `smart_scripts` SET `entryorguid` = 250070 WHERE `source_type` = 0 AND `entryorguid` = 8387001;
UPDATE `creature_loot_template` SET `Entry` = 250070 WHERE `Entry` = 8387001;
UPDATE `creature` SET `id` = 250070 WHERE `id` = 8387001 AND `guid` BETWEEN 48181000 AND 48181099;

-- Tracker Stillwind
UPDATE `creature_template` SET `entry` = 250074 WHERE `entry` = 8387007;
UPDATE `creature_template_difficulty` SET `Entry` = 250074, `LootID` = IF(`LootID` = 8387007, 250074, `LootID`) WHERE `Entry` = 8387007;
UPDATE `creature_template_model` SET `CreatureID` = 250074 WHERE `CreatureID` = 8387007;
UPDATE `creature_classic_level` SET `entry` = 250074 WHERE `entry` = 8387007;
UPDATE `creature_classic_stats` SET `entry` = 250074 WHERE `entry` = 8387007;
UPDATE `smart_scripts` SET `entryorguid` = 250074 WHERE `source_type` = 0 AND `entryorguid` = 8387007;
UPDATE `creature_loot_template` SET `Entry` = 250074 WHERE `Entry` = 8387007;
UPDATE `creature` SET `id` = 250074 WHERE `id` = 8387007 AND `guid` BETWEEN 48181000 AND 48181099;

-- Ancient of Decay
UPDATE `creature_template` SET `entry` = 250076 WHERE `entry` = 8387008;
UPDATE `creature_template_difficulty` SET `Entry` = 250076, `LootID` = IF(`LootID` = 8387008, 250076, `LootID`) WHERE `Entry` = 8387008;
UPDATE `creature_template_model` SET `CreatureID` = 250076 WHERE `CreatureID` = 8387008;
UPDATE `creature_classic_level` SET `entry` = 250076 WHERE `entry` = 8387008;
UPDATE `creature_classic_stats` SET `entry` = 250076 WHERE `entry` = 8387008;
UPDATE `smart_scripts` SET `entryorguid` = 250076 WHERE `source_type` = 0 AND `entryorguid` = 8387008;
UPDATE `creature_loot_template` SET `Entry` = 250076 WHERE `Entry` = 8387008;
UPDATE `creature` SET `id` = 250076 WHERE `id` = 8387008 AND `guid` BETWEEN 48181000 AND 48181099;

-- Gharalis the Abyssal
UPDATE `creature_template` SET `entry` = 250075 WHERE `entry` = 8387009;
UPDATE `creature_template_difficulty` SET `Entry` = 250075, `LootID` = IF(`LootID` = 8387009, 250075, `LootID`) WHERE `Entry` = 8387009;
UPDATE `creature_template_model` SET `CreatureID` = 250075 WHERE `CreatureID` = 8387009;
UPDATE `creature_classic_level` SET `entry` = 250075 WHERE `entry` = 8387009;
UPDATE `creature_classic_stats` SET `entry` = 250075 WHERE `entry` = 8387009;
UPDATE `smart_scripts` SET `entryorguid` = 250075 WHERE `source_type` = 0 AND `entryorguid` = 8387009;
UPDATE `creature_loot_template` SET `Entry` = 250075 WHERE `Entry` = 8387009;
UPDATE `creature` SET `id` = 250075 WHERE `id` = 8387009 AND `guid` BETWEEN 48181000 AND 48181099;

-- Kathris the Haunted
UPDATE `creature_template` SET `entry` = 250077 WHERE `entry` = 8387010;
UPDATE `creature_template_difficulty` SET `Entry` = 250077, `LootID` = IF(`LootID` = 8387010, 250077, `LootID`) WHERE `Entry` = 8387010;
UPDATE `creature_template_model` SET `CreatureID` = 250077 WHERE `CreatureID` = 8387010;
UPDATE `creature_classic_level` SET `entry` = 250077 WHERE `entry` = 8387010;
UPDATE `creature_classic_stats` SET `entry` = 250077 WHERE `entry` = 8387010;
UPDATE `smart_scripts` SET `entryorguid` = 250077 WHERE `source_type` = 0 AND `entryorguid` = 8387010;
UPDATE `creature_loot_template` SET `Entry` = 250077 WHERE `Entry` = 8387010;
UPDATE `creature` SET `id` = 250077 WHERE `id` = 8387010 AND `guid` BETWEEN 48181000 AND 48181099;

-- Khalith the Dreadspinner
UPDATE `creature_template` SET `entry` = 259902 WHERE `entry` = 8387021;
UPDATE `creature_template_difficulty` SET `Entry` = 259902, `LootID` = IF(`LootID` = 8387021, 259902, `LootID`) WHERE `Entry` = 8387021;
UPDATE `creature_template_model` SET `CreatureID` = 259902 WHERE `CreatureID` = 8387021;
UPDATE `creature_classic_level` SET `entry` = 259902 WHERE `entry` = 8387021;
UPDATE `creature_classic_stats` SET `entry` = 259902 WHERE `entry` = 8387021;
UPDATE `smart_scripts` SET `entryorguid` = 259902 WHERE `source_type` = 0 AND `entryorguid` = 8387021;
UPDATE `creature_loot_template` SET `Entry` = 259902 WHERE `Entry` = 8387021;
UPDATE `creature` SET `id` = 259902 WHERE `id` = 8387021 AND `guid` BETWEEN 48181000 AND 48181099;

-- Elder Tangleclaw
UPDATE `creature_template` SET `entry` = 259904 WHERE `entry` = 8387022;
UPDATE `creature_template_difficulty` SET `Entry` = 259904, `LootID` = IF(`LootID` = 8387022, 259904, `LootID`) WHERE `Entry` = 8387022;
UPDATE `creature_template_model` SET `CreatureID` = 259904 WHERE `CreatureID` = 8387022;
UPDATE `creature_classic_level` SET `entry` = 259904 WHERE `entry` = 8387022;
UPDATE `creature_classic_stats` SET `entry` = 259904 WHERE `entry` = 8387022;
UPDATE `smart_scripts` SET `entryorguid` = 259904 WHERE `source_type` = 0 AND `entryorguid` = 8387022;
UPDATE `creature_loot_template` SET `Entry` = 259904 WHERE `Entry` = 8387022;
UPDATE `creature` SET `id` = 259904 WHERE `id` = 8387022 AND `guid` BETWEEN 48181000 AND 48181099;
