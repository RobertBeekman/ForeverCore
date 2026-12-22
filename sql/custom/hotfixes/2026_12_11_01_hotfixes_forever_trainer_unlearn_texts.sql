-- Forever: the trainers' unlearn texts as on the official Forever server (screenshots of the trainer's first window and of
-- its talent menu). Broadcast 8271 ("I wish to unlearn my talents." in the hotfix) becomes "I wish to unlearn my class or legacy
-- talents."; broadcast 8262 ("Yes. I do.") becomes "Yes. I would like to unlearn my class talents.". Both are used by other menus
-- too, as on the official server. The rows keep their VerifiedBuild 69497. Registered in hotfix_data with the BroadcastText table
-- hash 35137211. Applied once by the updater.

REPLACE INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Yes. I would like to unlearn my class talents.', 'Yes. I would like to unlearn my class talents.', 8262, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 69497),
('I wish to unlearn my class or legacy talents.', 'I wish to unlearn my class or legacy talents.', 8271, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 69497);

DELETE FROM `hotfix_data` WHERE (`TableHash`, `RecordId`) IN ((35137211, 8262), (35137211, 8271));
INSERT INTO `hotfix_data` (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`) VALUES
(26114581, 4294646237, 35137211, 8262, 1, 71139),
(26114582, 4294646238, 35137211, 8271, 1, 71139);
