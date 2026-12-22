-- WoW Forever: Questioning Reethe (1273), follow-up to 2026_12_12_13. On dev (zoneq-1211c r3) the questioning, ambush and credit
-- worked, but Ogron (4983) never got home: his walk home used a second waypoint escort, which still carried the player from
-- the walk out as its escort target; when the player stayed at the island and Ogron walked more than 60 yd away, the escort
-- range check stopped him and despawned him (back only after his 360 s respawn), so nobody could hand the quest in.
-- TrinityCore walks him home with a plain move to his spawn point instead (no escort, no range check), and so do we now:
-- he walks back (pathfinding over the same ground he came along), and on arrival faces his spawn facing and is a quest
-- giver again. If a fight on the way makes him evade, he goes home by the evade and the same list runs (event 21).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=498302 AND `source_type`=9 AND `id`=3;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4983 AND `source_type`=0 AND `id` IN (6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(498302,9,3,0,0,0,100,0,0,0,0,0,0,69,1,0,0,0,0,0,8,0,0,0,-3317.64,-3125.36,33.0284,0,'Ogron - On Script - Walk Home'),
(4983,0,6,0,34,0,100,0,8,1,0,0,0,80,498303,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Walked Home - Run Script'),
(4983,0,7,0,21,0,100,0,0,0,0,0,0,80,498303,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Evaded Home - Run Script (quest giver again)');
