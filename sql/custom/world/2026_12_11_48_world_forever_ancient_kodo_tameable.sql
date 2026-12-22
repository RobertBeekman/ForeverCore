-- Kodo Roundup (5561), row 585: an Ancient Kodo (4702) could never be tamed (Kodo Kombobulator 18153 -> "bad targets").
-- 2026_12_06_31 set its faction to 35 (friendly) from the 5 Dec live capture. The kodos that capture saw as "Ancient Kodo"
-- were ones players had tamed: a tamed kodo turns into Tamed Kodo 11627 and friendly, but its guid keeps the 4702 it
-- spawned as, and the capture went by the guid. A wild Ancient Kodo is the same kind as the Aged (4700) and Dying (4701)
-- kodos beside it (15), and the Kombobulator only works on a unit that can be attacked.
UPDATE `creature_template` SET `faction`=15 WHERE `entry`=4702;
