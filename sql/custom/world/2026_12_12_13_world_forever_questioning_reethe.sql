-- WoW Forever: Questioning Reethe (1273, Dustwallow Marsh) could not be completed. Live players turn it in (EG Link turn_ins).
-- The 2026-09-28 VMaNGOS SmartAI import replaced Ogron's (4983) and Paval Reethe's (4980) scripts with VMaNGOS database
-- scripts. Those only walk Ogron to the island and back: in VMaNGOS the ambush and the quest credit came from C++
-- (npc_ogron), which we do not have. The TrinityCore scripts of Lieutenant Caldwell (5046), Private Hallan (5045) and the
-- Theramore Skirmishers (5044) stayed, but nothing summons them any more, and nothing gives the credit. The quest has no
-- objectives (Flags 2, completion event), so it stayed incomplete for good.
-- This puts back TrinityCore's Ogron/Reethe chain (TDB 335.24081, the same one Caldwell/Hallan/Skirmisher scripts belong to):
--   quest taken -> Ogron (immune to NPCs off) walks our VMaNGOS path 820498300 to Reethe's island, says "That's Reethe alright"
--   at node 9 (the path's 5 s stop) -> at the end the questioning (Ogron and Reethe lines), then Hallan, Caldwell and two
--   Skirmishers arrive -> Hallan's Fake Shot (7105) hits Reethe -> they turn hostile and attack -> Caldwell dies -> Reethe gives
--   the credit to players near him, talks, Ogron answers and walks back home on path 820498310.
-- Changes against TrinityCore, for our core and data:
--   * credit with action 152 (complete quest; action 15 is not loaded by our core), players within 40 yd of Reethe (TC: 15).
--     INFERRED: the wider range, so a player fighting at the edge of the ambush still gets it.
--   * Ogron dying fails the quest for players within 60 yd (TC: invoker only).
--   * Reethe is respawned when the quest is taken (as the VMaNGOS script did), so a second player does not find him dead.
--   * Ogron keeps no quest-giver flag from the walk out until he is home again, so nobody starts it twice at once.
--   * creature_text for Ogron and Reethe: TrinityCore's full set (all lines, broadcast texts 1669-1732); ours had only 4 + 4.
-- Lists 498000/498001 (Reethe) and 498300-498303 (Ogron) are TrinityCore's ids, free in our data. Safe to run again.

DELETE FROM `creature_text` WHERE `CreatureID` IN (4980,4983);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(4980,0,0,'W-what do you want? Just leave me alone...',12,0,100,0,0,0,0,1674,0,'Paval Reethe'),
(4980,1,0,'I swear, I didn''t steal anything from you! Here, take some of my supplies, just go away!',12,0,100,1,0,0,0,1675,0,'Paval Reethe'),
(4980,2,0,'I... Well, I may of taken a little thing or two from the inn... but what would an ogre care about that?',12,0,100,1,0,0,0,1708,0,'Paval Reethe'),
(4980,3,0,'Not one step closer, ogre!',12,0,100,25,0,0,0,1710,0,'Paval Reethe'),
(4980,4,0,'And I don''t know anything about this fire of yours...',12,0,100,1,0,0,0,1711,0,'Paval Reethe'),
(4980,5,0,'What was that? Did you hear something?',12,0,100,6,0,0,0,1731,0,'Paval Reethe'),
(4980,6,0,'%s staggers backwards as the arrow lodges itself deeply in his chest.',16,0,100,0,0,0,0,1732,0,'Paval Reethe'),
(4980,7,0,'Ugh... Hallan, didn''t think you had it in you...',12,0,100,0,0,0,0,1722,0,'Paval Reethe'),
(4980,8,0,'Must be your lucky day. Alright, I''ll talk. Just leave me alone. Look, you''re not going to believe me, but it wa... oh, Light, looks like the girl could shoot...',12,0,100,0,0,0,0,1725,0,'Paval Reethe'),
(4983,0,0,'I noticed some fire on that island over there. A human, too. Let''s go check it out, $n.',12,1,100,0,0,0,0,1669,0,'Ogron'),
(4983,1,0,'That''s Reethe alright. Let''s go see what he has to say, yeah?',12,1,100,0,0,0,0,1670,0,'Ogron'),
(4983,2,0,'Just tell us what you know about the Shady Rest Inn, and I won''t bash your skull in.',12,0,100,0,0,0,0,1707,0,'Ogron'),
(4983,3,0,'Look here, if you don''t tell me about the fire--',12,0,100,0,0,0,0,1709,0,'Ogron'),
(4983,4,0,'Damn it! You''d better not die on me, human!',12,0,100,0,0,0,0,1724,0,'Ogron'),
(4983,5,0,'Still with us, Reethe?',12,0,100,0,0,0,0,1726,0,'Ogron'),
(4983,6,0,'Looks dead to me. Not much use to us like this. You''d better go back and tell Krog what happened.',12,0,100,0,0,0,0,1729,0,'Ogron'),
(4983,7,0,'By the way, thanks for watching my back.',12,0,100,0,0,0,0,1730,0,'Ogron');

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (4980,4983) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (498000,498001,498300,498301,498302,498303) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
-- Ogron
(4983,0,0,0,6,0,100,0,0,0,0,0,0,6,1273,0,0,0,0,0,17,0,60,0,0,0,0,0,'Ogron - On Just Died - Fail Quest ''Questioning Reethe'''),
(4983,0,1,0,19,0,100,0,1273,0,0,0,0,80,498300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Quest ''Questioning Reethe'' Taken - Run Script'),
(4983,0,2,0,40,0,100,0,9,820498300,0,0,0,1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ogron - On Waypoint 9 Reached - Say Line 1'),
(4983,0,3,0,58,0,100,0,12,820498300,0,0,0,80,498301,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Waypoint Finished - Run Script'),
(4983,0,4,0,38,0,100,0,1,1,0,0,0,69,0,0,0,0,0,0,8,0,0,0,-3366.86,-3209.47,33.9713,0,'Ogron - On Data Set 1 1 - Move To Position'),
(4983,0,5,0,38,0,100,0,2,2,0,0,0,80,498302,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Data Set 2 2 - Run Script'),
(4983,0,6,0,58,0,100,0,12,820498310,0,0,0,80,498303,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Way Home Finished - Run Script'),
(498300,9,0,0,0,0,100,0,0,0,0,0,0,133,0,20031654,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Respawn Paval Reethe'),
(498300,9,1,0,0,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ogron - On Script - Say Line 0'),
(498300,9,2,0,0,0,100,0,0,0,0,0,0,53,0,820498300,0,0,0,0,7,0,0,0,0,0,0,0,'Ogron - On Script - Start Waypoint'),
(498300,9,3,0,0,0,100,0,0,0,0,0,0,145,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Immune to NPCs Off'),
(498301,9,0,0,0,0,100,0,0,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Remove Npc Flags'),
(498301,9,1,0,0,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 0 (Paval Reethe)'),
(498301,9,2,0,0,0,100,0,4000,4000,0,0,0,1,1,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 1 (Paval Reethe)'),
(498301,9,3,0,0,0,100,0,4000,4000,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Say Line 2'),
(498301,9,4,0,0,0,100,0,3500,3500,0,0,0,1,2,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 2 (Paval Reethe)'),
(498301,9,5,0,0,0,100,0,3500,3500,0,0,0,1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Say Line 3'),
(498301,9,6,0,0,0,100,0,2000,2000,0,0,0,1,3,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 3 (Paval Reethe)'),
(498301,9,7,0,0,0,100,0,3000,3000,0,0,0,1,4,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 4 (Paval Reethe)'),
(498301,9,8,0,0,0,100,0,3500,3500,0,0,0,1,5,0,0,0,0,0,19,4980,15,0,0,0,0,0,'Ogron - On Script - Say Line 5 (Paval Reethe)'),
(498301,9,9,0,0,0,100,0,0,0,0,0,0,12,5045,2,300000,0,0,0,8,0,0,0,-3384.6,-3211.34,34.868,0,'Ogron - On Script - Summon Private Hallan'),
(498301,9,10,0,0,0,100,0,0,0,0,0,0,12,5044,2,300000,0,0,0,8,0,0,0,-3384.44,-3208.48,34.849,0,'Ogron - On Script - Summon Theramore Skirmisher'),
(498301,9,11,0,0,0,100,0,0,0,0,0,0,12,5044,2,300000,0,0,0,8,0,0,0,-3385.62,-3209.87,34.904,0,'Ogron - On Script - Summon Theramore Skirmisher'),
(498301,9,12,0,0,0,100,0,0,0,0,0,0,12,5046,2,300000,0,0,0,8,0,0,0,-3381.5,-3209.2,35.037,0,'Ogron - On Script - Summon Lieutenant Caldwell'),
(498301,9,13,0,0,0,100,0,0,0,0,0,0,8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Set Reactstate Aggressive'),
(498302,9,0,0,0,0,100,0,3000,3000,0,0,0,1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Say Line 6'),
(498302,9,1,0,0,0,100,0,4000,4000,0,0,0,1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Say Line 7'),
(498302,9,2,0,0,0,100,0,5000,5000,0,0,0,145,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Immune to NPCs On'),
(498302,9,3,0,0,0,100,0,0,0,0,0,0,53,0,820498310,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Walk Home'),
(498303,9,0,0,0,0,100,0,0,0,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.38594,'Ogron - On Script - Set Orientation'),
(498303,9,1,0,0,0,100,0,0,0,0,0,0,81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogron - On Script - Quest Giver Again'),
-- Paval Reethe
(4980,0,0,0,8,0,100,0,7105,0,0,0,0,80,498000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Spellhit ''Fake Shot'' - Run Script'),
(4980,0,1,0,75,0,100,1,0,4983,10,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.77747,'Paval Reethe - On Ogron in Range - Set Orientation'),
(4980,0,2,0,75,0,100,1,0,4983,10,0,0,17,333,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Ogron in Range - Set Emote State 333'),
(4980,0,3,0,8,0,100,0,7105,0,0,0,0,90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Spellhit ''Fake Shot'' - Kneel'),
(4980,0,4,0,38,0,100,0,1,1,0,0,0,80,498001,2,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Data Set 1 1 - Run Script'),
(498000,9,0,0,0,0,100,0,0,0,0,0,0,1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Script - Say Line 6'),
(498000,9,1,0,0,0,100,0,2000,2000,0,0,0,1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Script - Say Line 7'),
(498000,9,2,0,0,0,100,0,0,0,0,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.771,'Paval Reethe - On Script - Set Orientation'),
(498000,9,3,0,0,0,100,0,2000,2000,0,0,0,1,2,0,0,0,0,0,19,5046,15,0,0,0,0,0,'Paval Reethe - On Script - Say Line 2 (Lieutenant Caldwell)'),
(498000,9,4,0,0,0,100,0,1000,1000,0,0,0,1,4,0,0,0,0,0,19,4983,15,0,0,0,0,0,'Paval Reethe - On Script - Say Line 4 (Ogron)'),
(498000,9,5,0,0,0,100,0,0,0,0,0,0,2,16,0,0,0,0,0,9,5045,0,15,0,0,0,0,'Paval Reethe - On Script - Set Faction 16 (Private Hallan)'),
(498000,9,6,0,0,0,100,0,0,0,0,0,0,2,16,0,0,0,0,0,9,5044,0,15,0,0,0,0,'Paval Reethe - On Script - Set Faction 16 (Theramore Skirmishers)'),
(498000,9,7,0,0,0,100,0,0,0,0,0,0,2,16,0,0,0,0,0,9,5046,0,15,0,0,0,0,'Paval Reethe - On Script - Set Faction 16 (Lieutenant Caldwell)'),
(498000,9,8,0,0,0,100,0,0,0,0,0,0,45,3,3,0,0,0,0,11,5045,30,0,0,0,0,0,'Paval Reethe - On Script - Set Data 3 3 (Private Hallan)'),
(498000,9,9,0,0,0,100,0,0,0,0,0,0,45,3,3,0,0,0,0,11,5044,30,0,0,0,0,0,'Paval Reethe - On Script - Set Data 3 3 (Theramore Skirmishers)'),
(498000,9,10,0,0,0,100,0,0,0,0,0,0,45,3,3,0,0,0,0,11,5046,30,0,0,0,0,0,'Paval Reethe - On Script - Set Data 3 3 (Lieutenant Caldwell)'),
(498001,9,0,0,0,0,100,0,0,0,0,0,0,152,1273,0,0,0,0,0,17,0,40,0,0,0,0,0,'Paval Reethe - On Script - Complete ''Questioning Reethe'''),
(498001,9,1,0,0,0,100,0,2000,2000,0,0,0,1,5,0,0,0,0,0,19,4983,15,0,0,0,0,0,'Paval Reethe - On Script - Say Line 5 (Ogron)'),
(498001,9,2,0,0,0,100,0,2000,2000,0,0,0,1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Script - Say Line 8'),
(498001,9,3,0,0,0,100,0,2000,2000,0,0,0,45,2,2,0,0,0,0,19,4983,30,0,0,0,0,0,'Paval Reethe - On Script - Set Data 2 2 (Ogron)'),
(498001,9,4,0,0,0,100,0,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Paval Reethe - On Script - Die');
