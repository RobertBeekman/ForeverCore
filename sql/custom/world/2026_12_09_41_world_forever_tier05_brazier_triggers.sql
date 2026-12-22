-- t05-1209 r2: Dungeon Set 2 brazier summons. On dev the Brazier of Beckoning landed for Mor Grayhoof and Isalien but their triggers
-- (16044 / 16045) never summoned the boss, while Jarien and Sothos' trigger 16046 did. The only data difference between them:
-- 16044, 16045, 16047 (Kormok) and 16048 (Lord Valthalak) carry UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC (0x300) and 16046 does not. These are
-- hidden, not attackable spell targets for the players' own brazier spells, so they get the same flags as 16046.
-- The C++ (classic_spell_t05_brazier_summon) logs which trigger each brazier spell picks and hits. Safe to run again.

UPDATE `creature_template` SET `unit_flags` = `unit_flags` & ~0x300 WHERE `entry` IN (16044, 16045, 16047, 16048);

DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_t05_brazier_summon';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(27184, 'classic_spell_t05_brazier_summon'),
(27190, 'classic_spell_t05_brazier_summon'),
(27191, 'classic_spell_t05_brazier_summon'),
(27201, 'classic_spell_t05_brazier_summon'),
(27202, 'classic_spell_t05_brazier_summon'),
(27203, 'classic_spell_t05_brazier_summon');
