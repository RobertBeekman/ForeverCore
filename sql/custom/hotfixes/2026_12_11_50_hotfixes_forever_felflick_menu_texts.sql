-- WoW Forever: the two talk texts of Felflick 263757's key menu (world 2026_12_11_50, quest 96322 Smoldering Sacrifice): the
-- greeting 314595 and the answer 315067. Neither the client's own data nor our hotfixes had them, so npc_text 90263757/90263758
-- had no text, the menu was dropped at start-up and Felflick showed only his quests (dev run 11 Dec). Texts as live players'
-- games showed them: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf build 1.60.1.71346
-- broadcast_text.enUS. Changed: converted to our table. hotfix_data ids 2126000-2126001 are ours (block 2126000-2126099).
-- Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (314595,315067);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('<Felflick''s eyes bore into you, an oily grin plastered over sharp teeth.>', '', 314595, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346),
('YOU!! Where did you get that key?!\r\n\r\n<The imp narrows his eyes and growls.>\r\n\r\nI don''t suppose you''d let me out for free. From the goodness of your wretched mortal heart? No?\r\n\r\nWhat do you want, fleshbag? Come to gloat at the captured demon?', '', 315067, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2126000 AND 2126001;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (314595,315067);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2126000,1397846000,35137211,314595,1,71346),
(2126001,1397846001,35137211,315067,1,71346);
