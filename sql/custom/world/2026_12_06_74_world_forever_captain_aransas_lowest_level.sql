-- Booty Bay, row 588: Captain Aransas (218229, ends Returning to Port 97048) stood in the water at 27.6 76.6 (Wook).
-- 2026_11_22_91 put him on the Wowhead spot at the height of the guard one floor up (15.32), off its edge.
-- Live: "On the lowest level of Booty Bay." (Wowhead Forever NPC 218229 comment); his three map pins are 27.4-27.6 76.4-76.6
-- (= -14418.9..-14427.4, 459.6..472.4). Middle of the pins, at the lowest walkway's height (3.7-4.1 for the guards and vendors
-- spawned on it, e.g. 20000649 at 3.91, 30051123 at 3.95). INFERRED: height and facing (towards the bay's centre, west).
UPDATE `creature` SET `position_x`=-14424.6, `position_y`=466.0, `position_z`=3.95, `orientation`=3.14 WHERE `guid`=47610005 AND `id`=218229;
