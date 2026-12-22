-- WoW Forever: talk texts of six NPCs whose menus came with world 2026_12_11_40 (dq1) and 2026_12_11_42 (dq3): Shurome 259585
-- (308627, 308631), Ogre Miner 260995 (310314), Maruke 265895 (315623, 315624), Enho Runehoof 265862 (315627, 315628). Neither the
-- client's own data nor our hotfixes had them, so those npc_text rows had no text, their menus were dropped at start-up and the
-- NPCs showed no menu (dev run 11 Dec). Texts as live players' games showed them: Data from Efficient Games (https://efficient.games),
-- licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf
-- texts.enUS. Changed: converted to our table. hotfix_data ids 2124000-2124006 are ours (block 2124000-2124099). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (308627,308631,310314,315623,315624,315627,315628);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Interesting. I was just musing about how few distractions there are around here. $n, your timing is impeccable!', '', 308627, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('You want me to teach you alchemy techniques? Do I look like a man with time to spare?', '', 308631, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('What you lookin'' at?', '', 310314, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('<Maruke runs a gentle hand through Dendarro''s black fur, and looks up to regard you with curious and defensive eyes.>\r\n\r\nCan I help you?', '', 315623, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('Thank you, stranger. I would not want Dendarro''s last moments to be in pain.\r\n\r\n<Maruke''s voice wavers slightly.>\r\n\r\nDendarro will...likely not last the night. He is all I have left to remember my mate by.\r\nWith his passing, only memories will remain.\r\n\r\n<Maruke places a gentle hand on Dendarro. She bows her head, and she blinks back tears.>\r\n\r\nOh, Dazgrul. I am so sorry I could not protect our small family.', '', 315624, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('<Enho looks to be sleeping, but his eyes crack open a fraction as you approach.>', '', 315627, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('<Enho reaches out a slow, shaky hand to try to take the poultice. He wheezes with the effort and grits his teeth. It is clear he is in immense pain.\r\n\r\nHe does his best to drink the poultice. After a few small gulps, his features relax slightly as he sighs in relief.\r\n\r\nHe gives you a weak grunt of thanks, then returns to sleep.>', '', 315628, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2124000 AND 2124006;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (308627,308631,310314,315623,315624,315627,315628);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2124000,1397844000,35137211,308627,1,71139),
(2124001,1397844001,35137211,308631,1,71139),
(2124002,1397844002,35137211,310314,1,71139),
(2124003,1397844003,35137211,315623,1,71139),
(2124004,1397844004,35137211,315624,1,71139),
(2124005,1397844005,35137211,315627,1,71139),
(2124006,1397844006,35137211,315628,1,71139);
