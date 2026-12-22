-- Client 1.60.1.71346: the TACT keys live sent on 9 Dec 2026 for the new raid content (Hyjal Summit map 2981, The Barrow Deeps map 3052):
-- 8290 = D1446FC3D23FF42D (live push 114647), 8292 = CF29827B0D101373 (push 114647), 8334 = 0DA4670DB36FB2A9 (push 113454).
-- Values from the public live hotfix cache (raidbots mirror, 10 Dec 11:24Z, TactKey records status valid); the same lookups and keys
-- are in wowdev/TACTKeys WoW.txt (added 9 Dec 23:07Z). Without them the client cannot read the raid parts of its own tables
-- (Map, DungeonEncounter, Creature, items). hotfix_data Ids 2121000-2121002, UniqueId = 2059862016 + key id as in 2026_09_28_01.
-- Safe to run again.
DELETE FROM `tact_key` WHERE `ID` IN (8290,8292,8334);
INSERT INTO `tact_key` (`ID`,`Key1`,`Key2`,`Key3`,`Key4`,`Key5`,`Key6`,`Key7`,`Key8`,`Key9`,`Key10`,`Key11`,`Key12`,`Key13`,`Key14`,`Key15`,`Key16`,`VerifiedBuild`) VALUES
(8290,58,96,0,46,148,245,131,179,83,24,121,230,150,151,177,35,71346),
(8292,20,119,141,82,219,42,52,56,210,133,17,183,85,124,201,125,71346),
(8334,98,36,134,86,148,49,44,108,12,73,227,87,35,202,181,124,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2121000 AND 2121002;
DELETE FROM `hotfix_data` WHERE `TableHash` = 3744420815 AND `RecordId` IN (8290,8292,8334);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2121000,2059870306,3744420815,8290,1,71346),
(2121001,2059870308,3744420815,8292,1,71346),
(2121002,2059870350,3744420815,8334,1,71346);
