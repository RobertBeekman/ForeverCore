-- The True Masters 4224: Ragged John's story fills the quest's "Ragged John's Story" objective.
-- The live client's quest has one objective, type 0 (monster) on Ragged John 9563 (Everlake import 2026_11_28_101,
-- QuestObjective 476336). A type 0 objective is filled by kill credit, never by opening the gossip (that only fills
-- type 3 talk-to objectives), so the end of his story (gossip 2064 option 0, actionlist 950000398) marked the quest
-- explored but left the objective at 0/1: the quest log said complete, Marshal Maxwell asked for it and never offered
-- the reward (TestPlayer onyatt-alli-1206-r2, 6 Dec). The story's end now gives the credit as well.
DELETE FROM `smart_scripts` WHERE `entryorguid`=950000398 AND `source_type`=9 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
  `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,
  `action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,
  `target_o`,`comment`) VALUES
(950000398,9,1,0,0,0,100,0,0,0,0,0,0,33,9563,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ragged John - end of his story - Invoker: kill credit 9563 (Ragged John''s Story, The True Masters 4224)');
