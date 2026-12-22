-- WoW Forever: two Mount Hyjal quests whose item spell needs a spell focus that was not in our world.
-- 96302 Arch Absolution (Marn Euhorn 264795): the Warding Ritual (item 273801, spell 1292532 -> credit 264528) needs spell
--   focus 2293 "Defiler's Remains". 96979 Sacred Refreshment (Galvinquam Leafsyre 267109): refilling the Drinking Gourd
--   (item 275991, spell 1298445 -> credit 267213) needs spell focus 2301 "Tranquility Falls". Dev has no gameobject for
--   either focus. Both get an unseen spell focus object on the spot where live players used the item (Summit of Eternity
--   5374,-3376.6 and Cradle of Tranquility 5266,-2360.2; ground height read on dev's maps 12-11).
-- Where players used the items: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf item_uses, objectives.
-- Changed: picked and converted to our tables. Spell focus ids from the client Spell data. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry` IN (48186900,48186901);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`Data0`,`Data1`) VALUES
(48186900,8,299,'Defiler''s Remains (spell focus)',2293,10),
(48186901,8,299,'Tranquility Falls (spell focus)',2301,10);
DELETE FROM `gameobject` WHERE `guid` IN (48186000,48186001);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
    `spawntimesecs`,`animprogress`,`state`) VALUES
(48186000,48186900,1,'0',5374,-3376.6,1655.6,0,0,0,0,1,300,255,1),
(48186001,48186901,1,'0',5266,-2360.2,1426.5,0,0,0,0,1,300,255,1);
