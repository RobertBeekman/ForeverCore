-- Questioning Reethe (1273), after 2026_12_12_14. Safe to run again.
-- Ogron's "follow me" line at node 9 of the walk out used the invoker as target, but a waypoint event has no invoker, so
-- the row was rejected at load. He speaks to the player himself (text group 1 already names the player via the stored
-- escort target), so the line now targets himself.
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=4983 AND `source_type`=0 AND `id`=2 AND `event_type`=40;
-- Coming home (point reached or home reached) may come while another of his action lists is still marked running; let
-- the "back home" list (face the camp, quest giver flag back) replace it so the flag always comes back.
UPDATE `smart_scripts` SET `action_param3`=1 WHERE `entryorguid`=4983 AND `source_type`=0 AND `id` IN (6,7) AND `action_type`=80;
