-- WoW Forever: Sickening Lights 95602 (world 2026_12_11_50). Live gives the quest FlagsEx 0x4000 (no credit for proxy
-- creatures), and our core then ignores a kill credit that has no killed unit with it. The Twilight Ritual Circle's
-- KillCredit1 272603 is such a proxy credit (Player::KilledMonster passes no guid for KillCredit), so killing circles
-- counted nothing (dev run 11 Dec). The circle now gives the 272603 credit itself when it dies, to everyone who tapped it,
-- with its own guid (SmartAI action 33 on self), which the flag allows. Live: players destroy the circles in the caves
-- under Sunnyglade and the objective "Twilight Ritual Circle destroyed" counts up (EG Link quests/objectives 71346).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=262006 AND `source_type`=0 AND `id`=96;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(262006,0,96,0,6,0,100,0,0,0,0,0,0,33,272603,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Twilight Ritual Circle - On death - Kill credit 272603 to its tappers (Sickening Lights 95602)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=262006;
