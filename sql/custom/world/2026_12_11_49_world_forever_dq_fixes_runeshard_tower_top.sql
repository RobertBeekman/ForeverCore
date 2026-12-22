-- 97010 Blind Vengeance: the spell focus from 2026_12_11_47 stood at ground height (z 1498.74) under the tower, but the
-- quest is done from the top of the Horde mage tower (climb the tower, stand on the ledge, throw down). The focus range
-- is 10 yards and counts height, so it never reached a player up there. Put it on the tower top (z 1559.24) and add a
-- second one on the lower ledge (z 1527.34); both heights are the floors found at this spot on dev's maps. Safe to run again.
UPDATE `gameobject` SET `position_z`=1559.24 WHERE `guid`=48186002;
DELETE FROM `gameobject` WHERE `guid`=48186003;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(48186003,48186902,1,'0',5531.6,-2779.2,1527.34,0,0,0,0,1,300,255,1);
