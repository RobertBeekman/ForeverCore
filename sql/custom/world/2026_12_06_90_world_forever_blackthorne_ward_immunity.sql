-- Blackthorne's Ward 1326056 (Blackthorne Pact members, Ve'han 267182): immune to damage of every school while it is on, as on live,
-- until the Staff of the Mountain removes it (classic_forever_quest_mechanics.cpp). The ward itself is put on in
-- 2026_12_06_81 (Pact members) and the Everlake file (Ve'han).
DELETE FROM `spell_script_names` WHERE `spell_id`=1326056 AND `ScriptName`='classic_spell_forever_blackthorne_ward';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (1326056, 'classic_spell_forever_blackthorne_ward');
