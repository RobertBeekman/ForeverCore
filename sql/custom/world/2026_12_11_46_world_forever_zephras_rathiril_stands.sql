-- Rathiril Sunlance (251903, Elder of the High Order, Zephras Isle), Discord 12-11 (dunningkruger1337): he walks around nonstop.
-- Our spawn came from the 70124 beta sniff import with random movement (6 yd). On live he stands: the 70862 live capture
-- (2026_11_11_10) shows him at his spot playing his idle animation 1037, and live player data (EG Link, CC BY 4.0) has him
-- at one spot, 3 yd from ours. A random walker also loops that idle animation while it moves. He stands now.
UPDATE `creature` SET `MovementType` = 0, `wander_distance` = 0 WHERE `guid` = 21100898 AND `id` = 251903;
