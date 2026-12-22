-- Feast of Winter Veil from 1 December, and the Fresh Holly reindeer at its mount's speed. Contributed by apennismightier
-- (ForeverBots-WinterVeil.cmd w3, 2026-12-08), taken as a world update with his rows; Karrz said yes to the holiday patch.
-- 1. Event 2 (Feast of Winter Veil) starts 1 December 00:00 instead of 16 December 23:00 (2026_10_27_51); its length grows by the
--    same minutes, so it still ends when it did. The gifts under the tree (event 21) stay on 25 December. Only when the event is
--    still on the 2026_10_27_51 start.
-- 2. Fresh Holly (Reindeer Transformation 25860, classic_spell_winter_veil_reindeer_transformation) swaps the mount for reindeer
--    25858 (mount under +100%) or 25859 (+100% or faster). In this client a mount's speed comes from Mount/MountCapability data,
--    and the two reindeer spells are not in it, so the reindeer moved at running pace. After the reindeer is cast the standard
--    ground mount speed 86457 (+60%) or the epic one 86458 (+100%) goes on too, and goes when the reindeer goes (his rebuild:
--    vanilla had the speed in the reindeer spell itself). The cast link (type 0) and not the aura link: w2's aura link put the
--    speed on a moment before the player counted as mounted and it was not counted. Nothing else links these spells.
-- Safe to run again.
UPDATE `game_event`
   SET `length` = `length` + TIMESTAMPDIFF(MINUTE, '2026-12-01 00:00:00', `start_time`),
       `start_time` = '2026-12-01 00:00:00'
 WHERE `eventEntry` = 2 AND `start_time` = '2026-12-16 23:00:00';
DELETE FROM `spell_linked_spell` WHERE `spell_trigger` IN (25858, 25859, -25858, -25859);
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`) VALUES
(25858, 86457, 0, 'Fresh Holly reindeer (25858): standard ground mount speed +60% (apennismightier)'),
(-25858, -86457, 0, 'Fresh Holly reindeer (25858) gone: its +60% speed goes too (apennismightier)'),
(25859, 86458, 0, 'Fresh Holly reindeer (25859): epic ground mount speed +100% (apennismightier)'),
(-25859, -86458, 0, 'Fresh Holly reindeer (25859) gone: its +100% speed goes too (apennismightier)');
