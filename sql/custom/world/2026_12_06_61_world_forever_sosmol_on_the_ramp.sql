-- Sos'mol 257281 stands inside the ruin wall in Alterac Mountains (Discord bug-reports, 2026-12-06: "supposed to be on the ramp").
-- His spawn (2026_11_05_99) is Wowhead Forever's pin, 38.4 61.2 on Alterac Mountains, which is rounded to 0.1% of the map (about
-- 2 yd), with the terrain height under it (162.66). That point is at the foot of the ruins' stone ramp, so he stood in the stonework.
-- Measured on dev (waitplayer-1206 r4, falling onto the spot and reading the floor): the stone ramp is at 171.7-172.2 along y -293.3
-- (rising with x) and 174.2 at 358.5 -290.4, open ground at his old point. He now stands on the ramp at 358.5 -293.3, floor 172.22,
-- 1.7 yd from the pin, which is inside the pin's rounding. Safe to run again.
UPDATE `creature` SET `position_x` = 358.5, `position_y` = -293.3, `position_z` = 172.22
WHERE `guid` = 25728100 AND `id` = 257281;
