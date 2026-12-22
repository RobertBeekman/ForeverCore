-- Silvia's Sword 79363 and Grant's Shield 79362 (Duskwood, Sirra Von'Indi) for every Alliance character, as on WoW Forever (Discord
-- 12-08: the start item says "requirements not met"). 2026_10_27_95 gave both the shaman mask 64 from the other Forever server; Wowhead
-- Forever shows them Alliance with no class, and the live race mask (EG Link quest data, build 71139) is 0x55155555B1354C4D. Safe to run again.
UPDATE `quest_template_addon` SET `AllowableClasses` = 0 WHERE `ID` IN (79362, 79363) AND `AllowableClasses` = 64;
UPDATE `quest_template` SET `AllowableRaces` = 6130900294268439629 WHERE `ID` IN (79362, 79363);
