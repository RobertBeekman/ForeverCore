-- Classic dungeon bosses: spells as seen in live Forever kills (EG Link combat logs, CC BY 4.0).
-- Lord Alexei Barov: Unholy Aura is up on live (script no longer casts Immolate, which live never shows).
DELETE FROM `creature_template_addon` WHERE `entry`=10504;
INSERT INTO `creature_template_addon` (`entry`,`auras`) VALUES (10504,'17467');

-- Antu'sul: VMaNGOS spell list ids that do not exist in this client (11314) or differ from live.
UPDATE `smart_scripts` SET `action_param1`=15659,`target_type`=2,`comment`="Antu'sul - In Combat - Cast 'Chain Lightning' (live 15659)" WHERE `entryorguid`=8127 AND `source_type`=0 AND `id`=13;
UPDATE `smart_scripts` SET `action_param1`=13281,`comment`="Antu'sul - In Combat - Cast 'Earth Shock' (live 13281)" WHERE `entryorguid`=8127 AND `source_type`=0 AND `id`=14;
UPDATE `smart_scripts` SET `action_param1`=17843,`comment`="Antu'sul - At 60% HP - Cast 'Flash Heal' (live 17843)" WHERE `entryorguid`=8127 AND `source_type`=0 AND `id`=12;

-- Lethtendris: Enlarge (22710) is cast on live, missing here. Timers inferred.
DELETE FROM `smart_scripts` WHERE `entryorguid`=14327 AND `source_type`=0 AND `id`=100;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(14327,0,100,0,0,0,100,0,10000,15000,25000,30000,11,22710,0,1,"Lethtendris - In Combat - Cast 'Enlarge' (live 22710), INFERRED timers");
