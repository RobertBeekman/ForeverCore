-- Ott's Masterwork 95125 (Dumpins, Discord bug-reports 12-06, row 592): the quest still did not complete after Ott's forging
-- (2026_11_29_08). The old script, which completed the quest at once, cast the credit spell Watch Ott craft the blade credit
-- 1282264 (kill credit 259966 to the allies around Ott, 60 yd) TRIGGERED at the player, and that credit arrived. The forging
-- script made Ott cast it untriggered on himself, which never reached the player. Now the forging ends as the old cast did
-- (triggered, at the player who started the forging), and that player also gets the credit directly (SmartAI action 33). This
-- covers the effect-134 targeting gap seen on other quests. Safe to run again.
UPDATE `smart_scripts` SET `action_param2`=2, `target_type`=7, `comment`='Ott - Forging - Cast Watch Ott craft the blade credit at the player (triggered)'
    WHERE `entryorguid`=353900 AND `source_type`=9 AND `id`=2;
DELETE FROM `smart_scripts` WHERE `entryorguid`=353900 AND `source_type`=9 AND `id`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(353900,9,3,0,0,0,100,0,0,0,0,0,33,259966,0,7,'Ott - Forging - Kill credit Watch Ott craft the blade to the player');
