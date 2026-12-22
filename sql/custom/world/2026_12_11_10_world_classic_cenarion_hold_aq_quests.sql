-- The quests for the Ruins of Ahn'Qiraj class sets at Cenarion Hold (a ring, a cloak and a weapon for each class, 27 quests) and Windcaller
-- Kaldon's Field Duty (8507, 8731) and Cenarion Battlegear (8800) could not be taken: nobody offered them.
-- Cause: vMaNGOS lists them in game_event_quest under event 86 'AQ War Effort (post-event)', the time after the gates of Ahn'Qiraj were
-- opened. 2026_10_17_51 put all of game_event_quest into game_event_seasonal_questrelation, and 2026_11_13_35 moved every quest of that
-- table from creature_queststarter to game_event_creature_quest, so that holiday quests are only offered while their holiday runs.
-- Event 86 is not a holiday: it is a world event (world_event = 1) with no start time and no prerequisite, which GameEventMgr never starts
-- by itself (GAMEEVENT_WORLD_INACTIVE), and no script starts it. The Ahn'Qiraj raids are open without it.
-- Fix: the quests are offered without the event again, as before 2026_11_13_35 and as in 1.12 once the gates were open, and they are not
-- seasonal. Who may take them (class, faction, level) is in quest_template and quest_template_addon and is not changed.
-- Source: 1.12 (Wowhead Classic, e.g. quest 8703 Ring of Eternal Justice starts at Windcaller Yessendra); the rows are those of the baseline
-- (vMaNGOS creature_questrelation). Safe to run twice.
DELETE FROM `creature_queststarter` WHERE (`id` = 15498 AND `quest` IN (8556, 8697, 8698, 8699, 8700, 8701, 8702, 8703, 8704))
  OR (`id` = 15499 AND `quest` IN (8558, 8705, 8706, 8707, 8708, 8709, 8710, 8711, 8712))
  OR (`id` = 15500 AND `quest` IN (8557, 8689, 8690, 8691, 8692, 8693, 8694, 8695, 8696))
  OR (`id` = 15540 AND `quest` IN (8507, 8731, 8800));
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
-- Windcaller Yessendra: the rings
(15498, 8556, 0), (15498, 8697, 0), (15498, 8698, 0), (15498, 8699, 0), (15498, 8700, 0), (15498, 8701, 0), (15498, 8702, 0),
(15498, 8703, 0), (15498, 8704, 0),
-- Warden Haro: the weapons
(15499, 8558, 0), (15499, 8705, 0), (15499, 8706, 0), (15499, 8707, 0), (15499, 8708, 0), (15499, 8709, 0), (15499, 8710, 0),
(15499, 8711, 0), (15499, 8712, 0),
-- Keyl Swiftclaw: the cloaks
(15500, 8557, 0), (15500, 8689, 0), (15500, 8690, 0), (15500, 8691, 0), (15500, 8692, 0), (15500, 8693, 0), (15500, 8694, 0),
(15500, 8695, 0), (15500, 8696, 0),
-- Windcaller Kaldon: Field Duty (both factions), Cenarion Battlegear
(15540, 8507, 0), (15540, 8731, 0), (15540, 8800, 0);

DELETE FROM `game_event_creature_quest` WHERE `eventEntry` = 86 AND `id` IN (15498, 15499, 15500, 15540)
  AND `quest` IN (8507, 8556, 8557, 8558, 8689, 8690, 8691, 8692, 8693, 8694, 8695, 8696, 8697, 8698, 8699, 8700, 8701, 8702, 8703, 8704,
                  8705, 8706, 8707, 8708, 8709, 8710, 8711, 8712, 8731, 8800);
DELETE FROM `game_event_seasonal_questrelation` WHERE `eventEntry` = 86
  AND `questId` IN (8507, 8556, 8557, 8558, 8689, 8690, 8691, 8692, 8693, 8694, 8695, 8696, 8697, 8698, 8699, 8700, 8701, 8702, 8703, 8704,
                    8705, 8706, 8707, 8708, 8709, 8710, 8711, 8712, 8731, 8800);
