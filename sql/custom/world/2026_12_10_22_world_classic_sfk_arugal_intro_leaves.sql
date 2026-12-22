-- Shadowfang Keep: the intro "Arugal" (10000) casts his teleport (6700) at the end of the courtyard intro and then stays
-- where he is (Discord bug-report, Juniormario 2026-12-10 "ShadowFang Keep": "casts teleport and stays put").
-- The VMaNGOS script (950001264) ends on the cast; nothing hid him after it. The instance script already hides him when the
-- intro is DONE and he is created again (classic_instance_shadowfang_keep.cpp, CSFK_NPC_ARUGAL: SetVisible(false)).
-- Now the script does the same 3 s after the cast: SMART_ACTION_SET_VISIBILITY 0 on himself. The 3 s is INFERRED (no
-- live capture of the intro). Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 950001264 AND `source_type` = 9 AND `id` = 11;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(950001264, 9, 11, 0, 0, 0, 100, 0, 3000, 3000, 47, 0, 1, 'SFK intro: Arugal is gone after his teleport (hidden as the instance does once the intro is DONE)');
