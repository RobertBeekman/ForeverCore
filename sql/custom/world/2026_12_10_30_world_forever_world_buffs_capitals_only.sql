-- WoW Forever hotfix 9 Dec: Warchief's Blessing (16609), Might of Stormwind (460939) and
-- Rallying Cry of the Dragonslayer (22888) reach players in all six capitals, and no longer
-- reach Durotar, the Barrens, Elwynn, Westfall or Redridge.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (16609,460939,22888) AND `ScriptName`='classic_spell_capital_world_buff';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(16609,'classic_spell_capital_world_buff'),
(460939,'classic_spell_capital_world_buff'),
(22888,'classic_spell_capital_world_buff');
