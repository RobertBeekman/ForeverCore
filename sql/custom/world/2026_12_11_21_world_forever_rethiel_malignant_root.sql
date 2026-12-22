-- WoW Forever: Rotheap Innards (279537, dropped by Nightveiled Rotheap 270589 in the Wetlands) are handed to Rethiel the
-- Greenwarden (1244) for the Malignant Root ring (282283) with his gossip option "I found something." (bug row 381). Rethiel
-- had no gossip at all, so the Innards had no use.
--   How it works on live: method.gg "How to get Malignant Root" guide (Rethiel at Wetlands 56.4 40.5, extra gossip option
--   "I found something.", he takes the Innards and gives the ring; no quest, level or reputation needed).
--   Greeting: BroadcastText 320921 (hotfixes 2026_12_11_20), from EG Link's live gossip record of npc 1244.
-- ESTIMATED: menu id 10001244 and option id 91244001 are ours (live ids unknown); the option shows only while the Innards are in
-- the bags; the ring is given before the Innards are taken, so a full bag keeps the Innards.
-- Safe to run again: every row is replaced by key.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry`=1244;
DELETE FROM `npc_text` WHERE `ID`=10001244;
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10001244,1,0,0,0,0,0,0,0,320921,0,0,0,0,0,0,0,71309);
DELETE FROM `gossip_menu` WHERE `MenuID`=10001244;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES (10001244,10001244,71309);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=10001244;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(10001244,91244001,0,0,'I found something.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71309);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=1244;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES (1244,10001244,71309);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=10001244;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,10001244,0,0,0,2,0,279537,1,0,0,0,0,'','Rethiel the Greenwarden - show "I found something." only with Rotheap Innards');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1244 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1244 AND `source_type`=0 AND `id` BETWEEN 100 AND 102;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1244,0,100,101,'',62,0,100,0,10001244,0,0,0,0,'',56,282283,1,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Rethiel the Greenwarden - On gossip option 0 selected - Add item Malignant Root 282283'),
(1244,0,101,102,'',61,0,100,0,0,0,0,0,0,'',57,279537,1,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Rethiel the Greenwarden - Linked - Remove item Rotheap Innards 279537'),
(1244,0,102,0,'',61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Rethiel the Greenwarden - Linked - Close gossip');
