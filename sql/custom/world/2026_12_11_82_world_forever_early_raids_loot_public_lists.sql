-- Hyjal Summit / Barrow Deeps early raids: loot lists filled from the public loot pages (method.gg "All WoW Forever Phase 1
-- Raid Loot", wowhead.com/forever Barrow Deeps rewards guide, both read 11 Dec; facts only). Their per-boss lists match our
-- ForeverDB lists and add the items below. Chances stay as before (no drop data anywhere: every count/chance here is INFERRED).
--  * 37 more items on 12 existing lists (references 48181800-48181815).
--  * Council of Thorns (8387011-8387013): its 3 items as list 48181816, 1 roll, on council member 8387011 (which member
--    carries the loot is INFERRED; the encounter needs all three dead anyway).
--  * The Wild King (8387015): Sorlandris and Darkened Apotheosis Signet as list 48181817 (1 roll), plus one tier chest token
--    each kill (Warden / Sentinel / Harbinger 279024-279026, equal chance INFERRED, like Kathris / Stillwind). His crown 278488
--    (2026_12_11_80) stays as it is.
--  * Barrow Deeps: each of the five bosses with a Corrupted Shard (pieces of the Brooch of the Wardens quest, 277172-277179)
--    drops it every kill (chance INFERRED).
-- Still NO known loot anywhere: Ravus and Darlissa, Del'lynar Songwood, Sonya Darkhallow (gold only).
-- Safe to run again.

DELETE FROM `reference_loot_template` WHERE ((`Entry` = 48181800 AND `Item` = 18202) OR (`Entry` = 48181807 AND `Item` = 272403) OR (`Entry` = 48181802 AND `Item` = 278259) OR (`Entry` = 48181802 AND `Item` = 278256) OR (`Entry` = 48181802 AND `Item` = 278218) OR (`Entry` = 48181802 AND `Item` = 278257) OR (`Entry` = 48181802 AND `Item` = 278260) OR (`Entry` = 48181802 AND `Item` = 278263) OR (`Entry` = 48181802 AND `Item` = 278268) OR (`Entry` = 48181802 AND `Item` = 278255) OR (`Entry` = 48181802 AND `Item` = 278258) OR (`Entry` = 48181802 AND `Item` = 279489) OR (`Entry` = 48181803 AND `Item` = 18203) OR (`Entry` = 48181803 AND `Item` = 278277) OR (`Entry` = 48181803 AND `Item` = 278297) OR (`Entry` = 48181803 AND `Item` = 278274) OR (`Entry` = 48181803 AND `Item` = 278295) OR (`Entry` = 48181803 AND `Item` = 278296) OR (`Entry` = 48181808 AND `Item` = 278441) OR (`Entry` = 48181804 AND `Item` = 278308) OR (`Entry` = 48181805 AND `Item` = 278314) OR (`Entry` = 48181805 AND `Item` = 278315) OR (`Entry` = 48181805 AND `Item` = 278316) OR (`Entry` = 48181806 AND `Item` = 16665) OR (`Entry` = 48181815 AND `Item` = 278395) OR (`Entry` = 48181815 AND `Item` = 278461) OR (`Entry` = 48181815 AND `Item` = 278474) OR (`Entry` = 48181810 AND `Item` = 18204) OR (`Entry` = 48181814 AND `Item` = 278959) OR (`Entry` = 48181811 AND `Item` = 278928) OR (`Entry` = 48181811 AND `Item` = 278929) OR (`Entry` = 48181811 AND `Item` = 278930) OR (`Entry` = 48181816 AND `Item` = 278443) OR (`Entry` = 48181816 AND `Item` = 278456) OR (`Entry` = 48181816 AND `Item` = 278455) OR (`Entry` = 48181817 AND `Item` = 278477) OR (`Entry` = 48181817 AND `Item` = 280213));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181800,0,18202,0,0,1,1,1,1,'Bandalar: Eskhandar''s Left Claw'),
(48181807,0,272403,0,0,1,1,1,1,'Ancient of Decay: Valiant''s Waistguard'),
(48181802,0,278259,0,0,1,1,1,1,'Time-Lost Battalion: Phantom Commander Cloak'),
(48181802,0,278256,0,0,1,1,1,1,'Time-Lost Battalion: Belt of Endless Marches'),
(48181802,0,278218,0,0,1,1,1,1,'Time-Lost Battalion: Rumination'),
(48181802,0,278257,0,0,1,1,1,1,'Time-Lost Battalion: Spiritbound Wristguards'),
(48181802,0,278260,0,0,1,1,1,1,'Time-Lost Battalion: Wraithfang Knives'),
(48181802,0,278263,0,0,1,1,1,1,'Time-Lost Battalion: Spritewing Mantle'),
(48181802,0,278268,0,0,1,1,1,1,'Time-Lost Battalion: Girdle of Living Granite'),
(48181802,0,278255,0,0,1,1,1,1,'Time-Lost Battalion: Echoesworn Brigandine'),
(48181802,0,278258,0,0,1,1,1,1,'Time-Lost Battalion: Greathelm of the Colossus'),
(48181802,0,279489,0,0,1,1,1,1,'Time-Lost Battalion: Starcaller Cord'),
(48181803,0,18203,0,0,1,1,1,1,'Sylvestris Dusksong: Eskhandar''s Right Claw'),
(48181803,0,278277,0,0,1,1,1,1,'Sylvestris Dusksong: Huntmaster''s Gauntlets'),
(48181803,0,278297,0,0,1,1,1,1,'Sylvestris Dusksong: Thundercrest Pauldrons'),
(48181803,0,278274,0,0,1,1,1,1,'Sylvestris Dusksong: Summitrider Footpads'),
(48181803,0,278295,0,0,1,1,1,1,'Sylvestris Dusksong: Girdle of Soothing Winds'),
(48181803,0,278296,0,0,1,1,1,1,'Sylvestris Dusksong: Aerieguard Breastplate'),
(48181808,0,278441,0,0,1,1,1,1,'Gharalis the Abyssal: Dreamless Sky Epaulets'),
(48181804,0,278308,0,0,1,1,1,1,'Anara Chillwind: Moonsplitter Cord'),
(48181805,0,278314,0,0,1,1,1,1,'Elder Minderel: Chain of the Dark Elder'),
(48181805,0,278315,0,0,1,1,1,1,'Elder Minderel: Helm of the Unbreakable'),
(48181805,0,278316,0,0,1,1,1,1,'Elder Minderel: Froststride Sabatons'),
(48181806,0,16665,0,0,1,1,1,1,'Tracker Stillwind: Tome of Tranquilizing Shot'),
(48181815,0,278395,0,0,1,1,1,1,'Nythus the Dreambound: Band of the Bound Wyrm'),
(48181815,0,278461,0,0,1,1,1,1,'Nythus the Dreambound: Secare''alas, Edge of Shattering Skies'),
(48181815,0,278474,0,0,1,1,1,1,'Nythus the Dreambound: Legplates of Mourning'),
(48181810,0,18204,0,0,1,1,1,1,'Chillhowl: Eskhandar''s Pelt'),
(48181814,0,278959,0,0,1,1,1,1,'Elder Tangleclaw: Skyhowl Spaulder'),
(48181811,0,278928,0,0,1,1,1,1,'Well of Sorrow: Manaflow Bracers'),
(48181811,0,278929,0,0,1,1,1,1,'Well of Sorrow: Moonmist Mask'),
(48181811,0,278930,0,0,1,1,1,1,'Well of Sorrow: Stillwater Striders'),
(48181816,0,278443,0,0,1,1,1,1,'Council of Thorns: Leggings of Ancient Council'),
(48181816,0,278456,0,0,1,1,1,1,'Council of Thorns: Rootbinder''s Boots'),
(48181816,0,278455,0,0,1,1,1,1,'Council of Thorns: Footwraps of Serenity'),
(48181817,0,278477,0,0,1,1,1,1,'The Wild King: Sorlandris, Branch of a Thousand Shapes'),
(48181817,0,280213,0,0,1,1,1,1,'The Wild King: Darkened Apotheosis Signet');
DELETE FROM `creature_loot_template` WHERE ((`Entry` = 8387011 AND `ItemType` = 1 AND `Item` = 48181816) OR (`Entry` = 8387015 AND `ItemType` = 1 AND `Item` = 48181817) OR (`Entry` = 8387015 AND `ItemType` = 0 AND `Item` = 279024) OR (`Entry` = 8387015 AND `ItemType` = 0 AND `Item` = 279025) OR (`Entry` = 8387015 AND `ItemType` = 0 AND `Item` = 279026) OR (`Entry` = 259867 AND `ItemType` = 0 AND `Item` = 277172) OR (`Entry` = 259902 AND `ItemType` = 0 AND `Item` = 277174) OR (`Entry` = 259907 AND `ItemType` = 0 AND `Item` = 277179) OR (`Entry` = 259904 AND `ItemType` = 0 AND `Item` = 277175) OR (`Entry` = 259866 AND `ItemType` = 0 AND `Item` = 277178));
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(8387011,1,48181816,100,0,1,0,1,1,'Council of Thorns: 1 item from the list each kill (count INFERRED)'),
(8387015,1,48181817,100,0,1,0,1,1,'The Wild King: 1 item from the list each kill (count INFERRED)'),
(8387015,0,279024,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279025,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(8387015,0,279026,0,0,1,2,1,1,'The Wild King: one tier token each kill (Warden/Sentinel/Harbinger, equal chance INFERRED)'),
(259867,0,277172,100,0,1,0,1,1,'Chillhowl: Corrupted Chillhowl Shard every kill (chance INFERRED)'),
(259902,0,277174,100,0,1,0,1,1,'Khalith the Dreadspinner: Corrupted Dreadspinner Shard every kill (chance INFERRED)'),
(259907,0,277179,100,0,1,0,1,1,'Amethrax: Corrupted Amethrax Shard every kill (chance INFERRED)'),
(259904,0,277175,100,0,1,0,1,1,'Elder Tangleclaw: Corrupted Tangleclaw Shard every kill (chance INFERRED)'),
(259866,0,277178,100,0,1,0,1,1,'Well of Sorrow: Corrupted Sorrowful Shard every kill (chance INFERRED)');
UPDATE `creature_template_difficulty` SET `LootID` = 8387011 WHERE `Entry` = 8387011 AND `DifficultyID` = 0;
UPDATE `creature_template_difficulty` SET `LootID` = 8387015 WHERE `Entry` = 8387015 AND `DifficultyID` = 0;
