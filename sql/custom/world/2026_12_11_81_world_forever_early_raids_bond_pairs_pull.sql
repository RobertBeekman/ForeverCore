-- Hyjal Summit / Barrow Deeps early raids: the two bonded boss pairs (Ravus 8387023 / Darlissa 8387024, Sylvestris 257638 /
-- Stormwraith 8387004) pull together. The r9 test pulled Ravus alone (Darlissa 21 yd away stayed out of the fight), so only
-- his bond went on and hits on him did not reach her. Now whichever is pulled tells the other (SetData 1 1), which joins the
-- fight and casts its own bond. Pulling the pair together is INFERRED (both must die for the encounter).
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (8387023,8387024,257638,8387004) AND `id` IN (10,11);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8387023,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,8387024,60,0,0,'',0,0,0,0,'Ravus - on aggro, pull Darlissa'),
(8387023,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ravus - pulled by Darlissa'),
(8387024,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,8387023,60,0,0,'',0,0,0,0,'Darlissa - on aggro, pull Ravus'),
(8387024,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Darlissa - pulled by Ravus'),
(257638,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,8387004,60,0,0,'',0,0,0,0,'Sylvestris Dusksong - on aggro, pull Stormwraith'),
(257638,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - pulled by Stormwraith'),
(8387004,0,10,0,'',4,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,0,'',19,257638,60,0,0,'',0,0,0,0,'Stormwraith - on aggro, pull Sylvestris'),
(8387004,0,11,0,'',38,0,100,0,1,1,0,0,0,'',38,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stormwraith - pulled by Sylvestris');
