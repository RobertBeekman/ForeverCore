-- Totemic Call 437009 does not move the totems (Discord bug-reports RU, 2026-12-06). "Relocates your active totems to your
-- location" (WoW Forever tooltip); the client spell only summons an Invisible Stalker at the shaman's feet, and the totems are moved
-- by the new spell script spell_sha_totemic_call (src/server/scripts/Spells/spell_shaman.cpp). Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` = 437009;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(437009,'spell_sha_totemic_call');
