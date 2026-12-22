-- Fixes after the 12-11 dev run of the dq1/dq3 kits (world 2026_12_11_40 and _42). Safe to run again.
-- 1) 97010 Blind Vengeance: the Explosive Runeshard (276145, spell 1298707) needs spell focus 2302 "Top of Horde Mage
--    Tower" (client spell data), and no object in our world is one, so the throw failed (reason 123). An unseen focus
--    object now stands where a live player threw it (5531.6,-2779.2 Mount Hyjal; height = the tower top on dev's maps).
--    Where the player threw it: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
--    (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf item_uses.
--    Changed: picked and converted to our tables.
DELETE FROM `gameobject_template` WHERE `entry`=48186902;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`Data0`,`Data1`) VALUES
(48186902,8,299,'Top of Horde Mage Tower (spell focus)',2302,10);
DELETE FROM `gameobject` WHERE `guid`=48186002;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(48186002,48186902,1,'0',5531.6,-2779.2,1498.74,0,0,0,0,1,300,255,1);

-- 2) Windshaper Boro: Call of Earth 92467 has no objectives, so once taken it is "complete" at once and the
--    "quest taken" condition (incomplete only) hid the Earth Sapta option. Show it while 92467 is in the log either way.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=41125 AND `SourceEntry`=1 AND `ConditionTypeOrReference` IN (9,47);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,41125,1,0,0,47,0,92467,10,0,0,0,0,'','Windshaper Boro - Earth Sapta option while Call of Earth 92467 is in the log (incomplete or complete)');

-- 3) 95432 Rise Up!: the quest has live's "no credit for proxy" flag, so the SmartAI credit (no creature named) never
--    counted. The Ogre Miner now uses classic_npc_forever_rise_up_ogre_miner, which names the miner in the credit.
DELETE FROM `smart_scripts` WHERE `entryorguid`=260995 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_forever_rise_up_ogre_miner' WHERE `entry`=260995;
