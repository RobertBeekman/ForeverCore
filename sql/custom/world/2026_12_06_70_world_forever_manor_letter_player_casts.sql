-- The Manor, Ravenholdt 6681 (BUGS-ALL row 522): rogues 24+ pick "<Take the letter>" ("May I have it, please.") at a rogue
-- trainer, the trainer casts Conjure Elegant Letter 21100 at them, and no Elegant Letter 17126 arrives. Probe letter-1203 on
-- dev (12-06): the gossip, its conditions and the action lists all run and 918 / 3401 cast 21100, but the item never reaches
-- the player's bags: 21100 creates its item for its caster, so the trainer got it. The VMaNGOS gossip scripts (converted as
-- "cast 21100 on the invoker") relied on their engine giving the item to the target.
-- Fix: in every action list that casts 21100 on the invoker, the invoker (the player) casts it on itself, triggered (no
-- cast time or reagents), so the letter is made in the player's bags. Covers the VMaNGOS lists 950000290... and Everlake's
-- 950000320 (Mathias Shaw and the other trainers it added). Safe to run again.
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=`action_param2`|2,
    `comment`=CONCAT(`comment`,' (player casts it on itself, row 522)')
WHERE `source_type`=9 AND `action_type`=11 AND `action_param1`=21100 AND `target_type`=7;
