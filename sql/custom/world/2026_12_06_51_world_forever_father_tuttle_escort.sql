-- This Light of Mine 93585: Father Tuttle 255597 never moves (Discord bug-reports, 2026-12-06). He named a C++ script,
-- npc_father_tuttle, that the core does not have, so taking the quest started nothing; and the quest had no completion event,
-- so it could be handed in to Magtoor 1776 at the Harborage without walking him there at all.
-- Now he is a SmartAI escort the way the classic escorts are (Protecting the Shipment 309, Willix the Importer 1144: quest flag
-- 0x2 completion event, no objective): taking the quest starts his walk from the bridge to the Harborage with the player as the
-- escort target. If he dies or the player gets too far away the quest fails; when he reaches the Harborage the quest is complete
-- for the player and the group (SmartAI::EndPath), then he leaves and comes back at the bridge 30 seconds later.
-- The route: the walk follows the ground between known standing spots on dry land (the creature spawns along the road and the
-- Harborage patrol path 800341590), with the server finding the way between them; not sniffed. Safe to run again.

UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 255597;
UPDATE `quest_template` SET `Flags` = `Flags` | 0x2 WHERE `ID` = 93585;

DELETE FROM `waypoint_path` WHERE `PathId` = 1100255597;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(1100255597,0,0,NULL,'Father Tuttle, This Light of Mine 93585 escort (bridge to the Harborage)');
DELETE FROM `waypoint_path_node` WHERE `PathId` = 1100255597;
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(1100255597,1,-10271.0,-2711.0,22.3,NULL,0),
(1100255597,2,-10198.0,-2740.0,23.4,NULL,0),
(1100255597,3,-10120.5,-2790.0,21.4,NULL,0),
(1100255597,4,-10114.4,-2817.3,22.0,NULL,0);

DELETE FROM `smart_scripts` WHERE `entryorguid` = 255597 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_param1`,`event_param2`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`target_param1`,`target_param2`,`comment`) VALUES
(255597,0,0,0,19,100,93585,0,53,0,1100255597,0,93585,0,7,0,0,'Father Tuttle - On quest 93585 accepted - Start the escort to the Harborage (player is the escort target)'),
(255597,0,1,0,58,100,4294967295,1100255597,41,5000,30,0,0,0,1,0,0,'Father Tuttle - Reached the Harborage - Leave, back at the bridge after 30 s');
