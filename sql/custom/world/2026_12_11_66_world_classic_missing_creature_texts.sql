-- Lines that creature scripts say but that had no text, and one quest NPC whose script never ran.
-- 2026_12_11_66_world_classic_missing_creature_texts.sql (2026-12-11).
--
-- 1. A sweep of the SmartAI rows of every spawned creature found Talk actions whose creature_text group does not exist, so
--    the creature says nothing. The rows came from the VMaNGOS EventAI conversion (smart_scripts comment "VMaNGOS EventAI
--    <script id>"), but the lines themselves were never brought over: the base TDB has none for these creatures and
--    2026_09_28_14 removed retail lines for them on a new database. Mute were, among others, Mr. Smite (Deadmines),
--    Mekgineer Thermaplugg (Gnomeregan), Gordok Brute and Prince Tortheldrin (Dire Maul), Immol'thar, the Gordok guards
--    and High Overlord Saurfang. Each line is the VMaNGOS 1.12 script's broadcast text (id kept, so the client's own
--    text and translations are used), with the VMaNGOS chat type, language, emote and sound.
--    Only groups that are still empty get rows. 7 more empty groups have no line in VMaNGOS either and are left alone.
-- 2. Rog'mar Trainee 256749 (A Serving of Strength 94481): its feeding credit is a SmartAI script (2026_11_29_12), but the
--    creature had no AIName on a database built from source, so the script never ran and the quest could not be done.
--    Set only while AIName is empty and it has no ScriptName.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `classic_creature_text_1211`;
CREATE TEMPORARY TABLE `classic_creature_text_1211` LIKE `creature_text`;
INSERT INTO `classic_creature_text_1211` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(646,0,0,'We''re under attack!  A vast, ye swabs! Repel the invaders! ',14,7,100,0,0,5777,0,1149,0,'VMaNGOS 1.12 text: Mr. Smite'),
(646,1,0,'You land lubbers are tougher than I thought! I''ll have to improvise! ',12,0,100,0,0,5778,0,1344,0,'VMaNGOS 1.12 text: Mr. Smite'),
(646,2,0,'D''ah! Now you''re making me angry!',12,0,100,0,0,5779,0,1345,0,'VMaNGOS 1.12 text: Mr. Smite'),
(7800,0,0,'Usurpers! Gnomeregan is mine!',14,0,100,0,0,5807,0,6173,0,'VMaNGOS 1.12 text: Mekgineer Thermaplugg'),
(7800,1,0,'My machines are the future! They''ll destroy you all!',14,0,100,0,0,5808,0,6174,0,'VMaNGOS 1.12 text: Mekgineer Thermaplugg'),
(7800,2,0,'And STAY dead!',14,0,100,0,0,5810,0,6175,0,'VMaNGOS 1.12 text: Mekgineer Thermaplugg'),
(7800,3,0,'Explosions! MORE explosions! I got to have more explosions!',14,0,100,0,0,5809,0,6176,0,'VMaNGOS 1.12 text: Mekgineer Thermaplugg'),
(11441,0,0,'I''ll crush you!',12,0,100,0,0,0,0,1925,0,'VMaNGOS 1.12 text: Gordok Brute'),
(11441,0,1,'Me smash! You die!',12,0,100,0,0,0,0,1926,0,'VMaNGOS 1.12 text: Gordok Brute'),
(11441,0,2,'Raaaaaaaaaaaaaaaaaaaaaaaaaaaaaar!!! Me smash $R!',12,0,100,0,0,0,0,1927,0,'VMaNGOS 1.12 text: Gordok Brute'),
(11441,1,0,'Me smash! You die!',12,0,100,0,0,0,0,1926,0,'VMaNGOS 1.12 text: Gordok Brute'),
(11486,0,0,'Who dares disrupt the sanctity of Eldre''Thalas? Face me, cowards!',14,0,100,0,0,0,0,9407,0,'VMaNGOS 1.12 text: Prince Tortheldrin'),
(11496,0,0,'%s goes into a frenzy!',16,0,100,0,0,0,0,1191,0,'VMaNGOS 1.12 text: Immol''thar'),
(14321,0,0,'%s lets out a deep roar, alerting nearby allies and becoming enraged!',16,0,100,0,0,0,0,9413,0,'VMaNGOS 1.12 text: Guard Fengus'),
(14323,0,0,'%s lets out a deep roar, alerting nearby allies and becoming enraged!',16,0,100,0,0,0,0,9413,0,'VMaNGOS 1.12 text: Guard Slip''kik'),
(14325,0,0,'%s goes into a frenzy!',16,0,100,0,0,0,0,1191,0,'VMaNGOS 1.12 text: Captain Kromcrush'),
(14326,0,0,'%s lets out a deep roar, alerting nearby allies and becoming enraged!',16,0,100,0,0,0,0,9413,0,'VMaNGOS 1.12 text: Guard Mol''dar'),
(14720,2,0,'Is that the best you can do?',12,0,100,0,0,0,0,11564,0,'VMaNGOS 1.12 text: High Overlord Saurfang'),
(14720,3,0,'%s''s eyes glow red for a brief moment.',16,0,100,0,0,0,0,11563,0,'VMaNGOS 1.12 text: High Overlord Saurfang'),
(262299,0,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'VMaNGOS 1.12 text: Eastgrotto Gorilla'),
(262300,0,0,'%s becomes enraged!',16,0,100,0,0,0,0,7798,0,'VMaNGOS 1.12 text: Eastgrotto Dweller');
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`)
SELECT n.`CreatureID`, n.`GroupID`, n.`ID`, n.`Text`, n.`Type`, n.`Language`, n.`Probability`, n.`Emote`, n.`Duration`, n.`Sound`, n.`SoundPlayType`, n.`BroadcastTextId`, n.`TextRange`, n.`comment`
FROM `classic_creature_text_1211` n
WHERE NOT EXISTS (SELECT 1 FROM `creature_text` c WHERE c.`CreatureID` = n.`CreatureID` AND c.`GroupID` = n.`GroupID`);
DROP TEMPORARY TABLE `classic_creature_text_1211`;

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 256749 AND IFNULL(`AIName`, '') = '' AND IFNULL(`ScriptName`, '') = '';
