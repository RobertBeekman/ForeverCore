-- Bloodied Insignia (268535), Discord VempirE: it dropped for Horde, but the quest it starts is Alliance-only.
-- The nine droppers from the quest data have a "team 469" loot condition. The three added from Questie on 11-08
-- (2026_11_08_12: Skeletal Soldier 250626, Ghoul 250627, Flesh Golem 255109) did not get it.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 1 AND `SourceGroup` IN (250626,250627,255109) AND `SourceEntry` = 268535;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(1,250626,268535,0,0,6,0,469,0,0,'',0,0,0,'','Bloodied Insignia - Alliance only'),
(1,250627,268535,0,0,6,0,469,0,0,'',0,0,0,'','Bloodied Insignia - Alliance only'),
(1,255109,268535,0,0,6,0,469,0,0,'',0,0,0,'','Bloodied Insignia - Alliance only');
