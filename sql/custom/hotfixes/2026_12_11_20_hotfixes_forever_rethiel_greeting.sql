-- WoW Forever: Rethiel the Greenwarden's greeting (BroadcastText 320921), which live sends as a hotfix; his new gossip menu
-- (world 2026_12_11_21) shows it. Text from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/); source github.com/JIVESCORP/eg-link-output-wowf broadcast_text, live build
-- 71309. Changed: converted to our table. hotfix_data id 2123000 is ours. Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID`=320921;
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('The roots and ferns speak well of you, small one. Although I have many names, I answer to few. But you may call me Rethiel.$B$BAnd you must harken... for these lands weep from festered wounds, and I would charge you to heal them.', '', 320921, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71309);
DELETE FROM `hotfix_data` WHERE `Id`=2123000;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId`=320921;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2123000,1397843000,35137211,320921,1,71309);
