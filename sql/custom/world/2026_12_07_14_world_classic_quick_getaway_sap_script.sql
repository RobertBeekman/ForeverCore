-- Quick Getaway (rogue talent 1310728): the speed (1329282) after a Sap never came, because Sap suppresses its caster's procs
-- (Attributes3 0x10000), so the talent's proc (spell_proc row of 2026_12_06_92) can't fire from it. The Sap that lands now casts the
-- speed itself: classic_spell_rog_sap_quick_getaway on every Sap rank. Safe to run again.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_rog_sap_quick_getaway';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(6770, 'classic_spell_rog_sap_quick_getaway'),
(2070, 'classic_spell_rog_sap_quick_getaway'),
(11297, 'classic_spell_rog_sap_quick_getaway');
