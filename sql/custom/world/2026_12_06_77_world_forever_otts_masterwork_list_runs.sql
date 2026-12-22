-- Ott's Masterwork 95125 (row 594, otts-1206 r3): why Ott never started forging. 2026_11_29_08 called the forging list 353900
-- with action_param2 = 1, which for action 80 is the TIMER TYPE (0 out of combat, 1 in combat only, 2 always), not "stop after
-- combat". Ott is never in combat at his anvil, so the list's timers never ran: no hammering, no credit, and the stuck list then
-- refused every later call (allowOverride 0). Out of combat timers, and a new accept or talk restarts the forging (allowOverride 1).
-- Safe to run again.
UPDATE `smart_scripts` SET `action_param2`=0, `action_param3`=1 WHERE `entryorguid`=3539 AND `source_type`=0 AND `id` IN (0,1) AND `action_type`=80;
