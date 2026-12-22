-- WoW Forever: greeting texts for four live gossip menus (world 2026_12_06_31): 307135 Mordent Evenshade (253471), 318504 Gretchen
-- Mayberry (257087), 321010 Loremaster Dibbs (2277). 307855 Ashe Amberhall (257591) is already in 2026_11_13_53.
-- Neither the client's own data nor our hotfixes had these three: the live server sent them as DB replies, and Karrz's live
-- client cache of 5 December 2026 (enUS) holds them with Blizzard's values. hotfix_data ids 2109790-2109792 are ours.
-- Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (307135,318504,321010);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Welcome to Shen''dralas, or what remains of it.\r\n\r\nI hope you can appreciate the majesty of this place, even if it is a haunted shell of its former self.', '', 307135, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('', 'Need a lift? Our gryphons are always ready to take to the skies.', 318504, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('Hello, $n! What can I do for you?', '', 321010, 0, 0, 0, 257, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2109790 AND 2109792;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (307135,318504,321010);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2109790,1397829790,35137211,307135,1,71139),
(2109791,1397829791,35137211,318504,1,71139),
(2109792,1397829792,35137211,321010,1,71139);
-- Russian, from Karrz's live capture of 5 December 2026 19:55 (ruRU).
DELETE FROM `broadcast_text_locale` WHERE `ID` IN (307135,318504,321010) AND `locale`='ruRU';
INSERT INTO `broadcast_text_locale` (`ID`,`locale`,`Text_lang`,`Text1_lang`,`VerifiedBuild`) VALUES
(307135,'ruRU','Добро пожаловать в Шен''дралас. Точнее, его руины.\r\n\r\nНадеюсь, ты оценишь великолепие города, пусть даже от него мало что осталось.','',71139),
(318504,'ruRU','','Подбросить тебя куда-нибудь? Наши грифоны всегда готовы отправиться в полет.',71139),
(321010,'ruRU','Здравствуй, $n! Чем могу помочь?','',71139);
