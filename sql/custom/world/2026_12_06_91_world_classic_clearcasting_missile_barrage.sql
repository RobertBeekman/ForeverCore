-- Clearcasting (mage, 12536): an Arcane Missiles that Missile Barrage already makes free keeps Clearcasting up (classic_spell_mage_clearcasting).
DELETE FROM `spell_script_names` WHERE `spell_id` = 12536 AND `ScriptName` = 'classic_spell_mage_clearcasting';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (12536, 'classic_spell_mage_clearcasting');
