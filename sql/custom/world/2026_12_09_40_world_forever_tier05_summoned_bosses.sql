-- Dungeon Set 2 (Tier 0.5) summoned bosses, best guess until a live kill is captured. Client 71346 added their DungeonEncounter rows
-- (3758 Theldren, 3759 Isalien, 3760 Jarien and Sothos, 3761 Mor Grayhoof); the C++ hooks those ids into the instance scripts.
-- Mor Grayhoof 16080 and Jarien 16101 / Sothos 16102 had no fight at all (no ScriptName, no SmartAI): C++ classic_boss_mor_grayhoof
-- (blackrock_spire) and classic_boss_jarien / classic_boss_sothos (stratholme). Texts are the client broadcast texts.
-- Theldren (C++ already) and Isalien (SmartAI already) are unchanged. Safe to run again.

UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_mor_grayhoof' WHERE `entry` = 16080;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_jarien' WHERE `entry` = 16101;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_sothos' WHERE `entry` = 16102;

-- Mor Grayhoof swings every 2.4 s in classic (1.2 s is the later value; VMaNGOS fixed the same)
UPDATE `creature_template` SET `BaseAttackTime` = 2400 WHERE `entry` = 16080 AND `BaseAttackTime` = 1200;

DELETE FROM `creature_text` WHERE `CreatureID` IN (16080, 16097, 16101, 16102, 16103, 16104);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(16080, 0, 0, 'All of Nature''s might is at my disposal, puny mortals. Let us see which of my many forms it will be that ends your suffering!', 14, 0, 100, 0, 0, 0, 0, 11966, 0, 'Mor Grayhoof - aggro'),
(16080, 1, 0, 'Though I move on in peace, you all have my undying gratitude. Thank you for freeing me of the curse of my folly and greed.', 14, 0, 100, 0, 0, 0, 0, 11861, 0, 'Mor Grayhoof - death'),
(16097, 0, 0, 'My torture is ended and now I can join the Goddess. Thank you so very much!', 14, 0, 100, 0, 0, 0, 0, 11860, 0, 'Isalien - death'),
(16101, 0, 0, 'Hello, brother.', 14, 0, 100, 0, 0, 0, 0, 11971, 0, 'Jarien - summoned'),
(16101, 1, 0, 'Would-be interlopers, I''m afraid.', 14, 0, 100, 0, 0, 0, 0, 11973, 0, 'Jarien - summoned 6 s'),
(16101, 2, 0, 'Yes, we shall!', 14, 0, 100, 0, 0, 0, 0, 11975, 0, 'Jarien - summoned 12 s'),
(16101, 3, 0, '%s goes into a rage after seeing $n fall in battle!', 16, 0, 100, 0, 0, 0, 0, 11939, 0, 'Jarien - Sothos died'),
(16102, 0, 0, 'Hello, sister. What have we here?', 14, 0, 100, 0, 0, 0, 0, 11972, 0, 'Sothos - summoned 3 s'),
(16102, 1, 0, 'Shall we slay them for the impertinence of disturbing our sleep?', 14, 0, 100, 0, 0, 0, 0, 11974, 0, 'Sothos - summoned 9 s'),
(16102, 2, 0, '%s goes into a rage after seeing $n fall in battle!', 16, 0, 100, 0, 0, 0, 0, 11939, 0, 'Sothos - Jarien died'),
(16103, 0, 0, 'Thank you for freeing me, my brother, and all of you! We can finally rest in peace now.', 14, 0, 100, 0, 0, 0, 0, 11819, 0, 'Spirit of Jarien - both dead'),
(16104, 0, 0, 'Thank you for freeing me, my sister, and all of you! We can finally rest in peace now.', 14, 0, 100, 0, 0, 0, 0, 11859, 0, 'Spirit of Sothos - both dead');

-- Isalien's death line (her SmartAI has no death event yet)
DELETE FROM `smart_scripts` WHERE `entryorguid` = 16097 AND `source_type` = 0 AND `id` = 6;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(16097, 0, 6, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Isalien - On Death - Say Line 0');

-- Jarien and Sothos Trigger: the pair stood on top of each other at the trigger; put them either side of the throne, facing each other
UPDATE `smart_scripts` SET `target_type` = 8, `target_x` = 3420.1345, `target_y` = -3056.9397, `target_z` = 136.4981, `target_o` = 0.2089
    WHERE `entryorguid` = 16046 AND `source_type` = 0 AND `id` IN (1, 4) AND `action_type` = 12 AND `action_param1` = 16101;
UPDATE `smart_scripts` SET `target_type` = 8, `target_x` = 3427.8225, `target_y` = -3055.5828, `target_z` = 136.4981, `target_o` = 3.3191
    WHERE `entryorguid` = 16046 AND `source_type` = 0 AND `id` IN (0, 3) AND `action_type` = 12 AND `action_param1` = 16102;
