-- Quest chain gates as live Forever (ported from Everlake world data 06d55f0cb, buildthehomelab, GPL-3).
-- Night Elf class sigils 3116-3119 after the second The Balance of Nature (457); Chemist Fuely's repeatable
-- tests 4561 / 4661 only while 4294 / 4293 are in the log; 3097 and 3903 guards (only change a wrong value).
-- Each update only fires while the row still holds the old value.

UPDATE `quest_template_addon` SET `PrevQuestID` = 457 WHERE `ID` IN (3116, 3117, 3118, 3119) AND `PrevQuestID` = 456;
UPDATE `quest_template_addon` SET `PrevQuestID` = -4294 WHERE `ID` = 4561 AND `PrevQuestID` = 0;
UPDATE `quest_template_addon` SET `PrevQuestID` = -4293 WHERE `ID` = 4661 AND `PrevQuestID` = 0;
UPDATE `quest_template_addon` SET `PrevQuestID` = 364 WHERE `ID` = 3097 AND `PrevQuestID` = 369;
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 3903 AND `PrevQuestID` = 33;
