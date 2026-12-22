-- Dunston Checks Out 94927 (Riverglades, Bolder'ok): the escort that follows An Ogre's Captive 96126.
-- Quest record: Karrz's live client cache of 8 Dec (build 71309) and EG Link quests (Efficient Games, CC BY 4.0); completion text
-- and Dunston's four lines: Wowhead Forever. The walk: Karrz's live capture of 8 Dec 11:23 (snf1208-dunston-94927-escort-route.tsv),
-- every point and height is where live Dunston walked. Flags 3: completion event, fails if Dunston dies or the player leaves him.
-- Safe to run again: every row is deleted by key first.

-- 94927 Dunston Checks Out: Dunston Willis 259057 gives it after An Ogre's Captive 96126, walks the player out through Bolder'ok (escort below), Watcher Cornelius 259352 takes it (Karrz's live capture 8 Dec: accepted 09:49 from Dunston, handed in to Cornelius 10:23, choice 275025)
DELETE FROM `quest_template` WHERE `ID`=94927;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94927,2,16591,0,0,6,1.0,0,1.0,0,0,0,36700163,6130900294268439629,0,0,0,0,0,0,275025,1,275023,1,275021,1,0,0,2826,6,0,0,0,0,0,0,0,'Dunston Checks Out','Help Dunston break out of Bolder''ok then return to Watcher Cornelius.','When you''re ready, I''ll unlock my shackles, and we''ll commence the escape. We''ll take the quickest route, right through the center of camp. Be prepared for a fight.\n\nOnce we''re out, I''ll return to Farholde for medical treatment. As a final favor, I ask that you update Cornelius on my whereabouts. Frankly, the last thing I want after all this is to get an earful from that man.','Help Dunston break out of Bolder''ok','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=94927;
DELETE FROM `quest_template_addon` WHERE `ID`=94927;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (94927,0,0,96126,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=94927;
DELETE FROM `quest_classic_level` WHERE `ID`=94927;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94927,44,38,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94927;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94927,2,44);
DELETE FROM `creature_queststarter` WHERE `quest`=94927;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94927;
DELETE FROM `creature_questender` WHERE `quest`=94927;
DELETE FROM `gameobject_questender` WHERE `quest`=94927;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259057,94927,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259352,94927,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (259057,259352);
DELETE FROM `quest_offer_reward` WHERE `ID`=94927;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (94927,0,0,0,0,0,0,0,0,'Dunston''s gone back to Farholde? Finally! Next time I see him, he''ll be paying for our drinks. Thank you for the help. I might finally get to see a real bed soon.',0);

-- The escort. Walk (path 25905700): the 22 points live Dunston walked from his shackles through the middle of the camp, fights
-- left out (he stops to fight whatever comes at him and then goes on). At the last point, the edge of the camp, live Dunston stood
-- about 8 s; the escort ends there and the quest is done for the player (and group members near him). Then he runs on south
-- towards Farholde (path 25905701, the 13 points live Dunston ran until he was out of the player's sight) and on to where he was
-- seen standing 8 minutes later (-7535.3,-5766.3), and is gone 7 minutes after he starts running; he is back at his shackles after
-- his spawn's respawn time. In fights he charges (22120, row 0 from 2026_11_29_50) and uses Bash (1260650) about every 20 s, both
-- seen in the capture.
-- INFERRED: which of his four lines goes where (Wowhead Forever lists them without order; the capture has no chat), the 8 s
-- before he starts walking (the capture: accepted 09:49:40, first step 09:49:48), the run beyond the capture (pathfinding) and
-- the 5 minutes standing there.
DELETE FROM `waypoint_path` WHERE `PathId` IN (25905700,25905701);
DELETE FROM `waypoint_path_node` WHERE `PathId` IN (25905700,25905701);
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(25905700,0,0,2.5,'Dunston Willis - 94927 Dunston Checks Out, out of Bolder''ok (live capture 8 Dec)'),
(25905701,1,0,NULL,'Dunston Willis - after 94927, runs off towards Farholde (live capture 8 Dec)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(25905700,1,-6877.846,-5218.632,91.174,NULL,0),
(25905700,2,-6885.136,-5214.501,91.215,NULL,0),
(25905700,3,-6893.762,-5207.168,93.033,NULL,0),
(25905700,4,-6903.531,-5194.432,92.166,NULL,0),
(25905700,5,-6910.656,-5180.119,89.683,NULL,0),
(25905700,6,-6916.255,-5173.877,88.610,NULL,0),
(25905700,7,-6925.840,-5168.837,87.038,NULL,0),
(25905700,8,-6961.188,-5164.205,84.959,NULL,0),
(25905700,9,-6989.200,-5146.575,84.541,NULL,0),
(25905700,10,-7024.224,-5116.399,84.541,NULL,0),
(25905700,11,-7047.997,-5097.271,84.112,NULL,0),
(25905700,12,-7073.083,-5112.948,79.641,NULL,0),
(25905700,13,-7098.629,-5126.711,77.354,NULL,0),
(25905700,14,-7130.497,-5122.549,76.949,NULL,0),
(25905700,15,-7152.712,-5114.908,76.577,NULL,0),
(25905700,16,-7178.622,-5102.108,74.776,NULL,0),
(25905700,17,-7197.833,-5097.102,74.642,NULL,0),
(25905700,18,-7237.543,-5098.135,71.064,NULL,0),
(25905700,19,-7251.781,-5098.123,68.179,NULL,0),
(25905700,20,-7268.417,-5097.049,65.112,NULL,0),
(25905700,21,-7281.672,-5098.141,63.757,NULL,0),
(25905700,22,-7291.568,-5100.943,63.168,NULL,0),
(25905701,1,-7310.708,-5117.734,62.895,NULL,0),
(25905701,2,-7318.037,-5128.120,62.682,NULL,0),
(25905701,3,-7324.424,-5139.432,62.275,NULL,0),
(25905701,4,-7334.924,-5152.710,61.122,NULL,0),
(25905701,5,-7345.226,-5156.920,61.037,NULL,0),
(25905701,6,-7356.898,-5158.082,61.663,NULL,0),
(25905701,7,-7371.238,-5157.495,61.823,NULL,0),
(25905701,8,-7381.199,-5156.615,63.196,NULL,0),
(25905701,9,-7393.988,-5155.059,63.253,NULL,0),
(25905701,10,-7411.538,-5151.410,61.042,NULL,0),
(25905701,11,-7418.898,-5147.215,61.274,NULL,0),
(25905701,12,-7424.806,-5142.722,60.533,NULL,0),
(25905701,13,-7428.462,-5139.675,60.323,NULL,0);
DELETE FROM `creature_text` WHERE `CreatureID`=259057;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(259057,0,0,'Freedom! Let''s put some distance between us and them. Stay close.',12,0,100,0,0,0,0,0,0,'Dunston Willis - 94927 accepted'),
(259057,1,0,'Quickly, let''s go before we raise too much of an alarm.',12,0,100,0,0,0,0,0,0,'Dunston Willis - 94927 first step'),
(259057,2,0,'Thank you, friend. I owe you my life.',12,0,100,0,0,0,0,0,0,'Dunston Willis - 94927 out of the camp'),
(259057,3,0,'I need to rest a moment before going to Farholde. I''ll make it back on my own. You can go to Cornelius and send word of my rescue.',12,0,100,0,0,0,0,0,0,'Dunston Willis - 94927 out of the camp 2');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=259057 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=259057 AND `source_type`=0 AND `id` BETWEEN 89 AND 99;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (25905700,25905701) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259057,0,89,0,'',0,0,100,0,5000,8000,18000,22000,0,'',11,1260650,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Dunston Willis - In combat - Bash'),
(259057,0,90,91,'',19,0,100,0,94927,0,0,0,0,'',64,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Dunston Willis - On 94927 accepted - Remember the player'),
(259057,0,91,92,'',61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - No quest marker while escaping'),
(259057,0,92,93,'',61,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - Defensive, he fights back'),
(259057,0,93,94,'',61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - Say freedom'),
(259057,0,94,0,'',61,0,100,0,0,0,0,0,0,'',80,25905700,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - Start the escape in 8 s'),
(259057,0,95,0,'',40,0,100,0,1,25905700,0,0,0,'',1,1,0,0,0,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Dunston Willis - First step - Say quickly'),
(259057,0,96,97,'',58,0,100,0,0,25905700,0,0,0,'',1,2,0,0,0,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Dunston Willis - Out of the camp (escort done, quest 94927 done for the player) - Say thank you'),
(259057,0,97,98,'',61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - Still no quest marker'),
(259057,0,98,0,'',61,0,100,0,0,0,0,0,0,'',80,25905701,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Linked - Rest, then run off'),
(259057,0,99,0,'',58,0,100,0,0,25905701,0,0,0,'',69,1,0,0,0,0,0,0,'',8,0,0,0,0,'',-7535.27,-5766.34,51.14,0,'Dunston Willis - Run done - On to where live Dunston was seen 8 min later'),
(25905700,9,0,0,'',0,0,100,0,8000,8000,0,0,0,'',53,0,25905700,0,94927,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Dunston Willis - Escort the player out of Bolderok (quest fails if he dies or the player leaves him)'),
(25905701,9,0,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Dunston Willis - Say he will rest'),
(25905701,9,1,0,'',0,0,100,0,8000,8000,0,0,0,'',53,1,25905701,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Run off towards Farholde'),
(25905701,9,2,0,'',0,0,100,0,0,0,0,0,0,'',41,420000,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Dunston Willis - Gone 7 min after he starts running (about 5 min standing there)');
