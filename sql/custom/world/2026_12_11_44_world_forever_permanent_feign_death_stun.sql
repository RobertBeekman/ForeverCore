-- WoW Forever: the corpses on Zephras Isle stood up. Tower Watchman 253357, Al'Aketh Attacker 253787 and Slain Fledgling 258458
-- carry Permanent Feign Death 1239173 (live sniff aura). Its only effect is a stun, so the creatures stood stunned instead of
-- lying dead. The aura now runs classic_spell_gen_permanent_feign_death_stun (fake dead + feign death flags, passive), as
-- 29266 and 96733 do. Needs the worldserver build with that script. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id`=1239173;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1239173,'classic_spell_gen_permanent_feign_death_stun');
