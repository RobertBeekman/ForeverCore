-- Hyjal Summit / Barrow Deeps early raids: fuller boss loot lists. Data from ForeverDB.net (forever-db, GPL-3.0,
-- https://github.com/foreverfraddons/forever-db, build 2026-12-10 3f0e7247dd2f4182): which creature drops which raid items,
-- from client data (no names, no chances). Each list only gets the items forever-db has for the creature whose list matches
-- ours; drop counts stay as they were (1 or 2 per kill, INFERRED). Our own items stay. Left out: lists that do not clearly
-- match (Time-Lost Battalion, Amethrax), the tier tokens (already their own roll) and the Corrupted ... Shard items (277172,
-- 277174, 277175; how they drop is not known).
-- Bandalar: 14 -> 18 (forever-db creature 249790)
-- Old Gloomlurker: 15 -> 18 (forever-db creature 250070)
-- Sylvestris Dusksong: 3 -> 9 (forever-db creature 257638)
-- Anara Chillwind: 10 -> 15 (forever-db creature 249787)
-- Elder Minderel: 3 -> 9 (forever-db creature 253861)
-- Tracker Stillwind: 2 -> 5 (forever-db creature 250074)
-- Ancient of Decay: 2 -> 17 (forever-db creature 250076)
-- Gharalis the Abyssal: 16 -> 18 (forever-db creature 250075)
-- Kathris the Haunted: 3 -> 6 (forever-db creature 250077)
-- Chillhowl: 4 -> 9 (forever-db creature 259867)
-- Well of Sorrow: 1 -> 4 (forever-db creature 259866)
-- Khalith the Dreadspinner: 6 -> 10 (forever-db creature 259902)
-- Elder Tangleclaw: 6 -> 9 (forever-db creature 259904)
DELETE FROM `reference_loot_template` WHERE ((`Entry`=48181800 AND `Item`=278213) OR (`Entry`=48181800 AND `Item`=278214) OR (`Entry`=48181800 AND `Item`=278215) OR (`Entry`=48181800 AND `Item`=278513) OR (`Entry`=48181801 AND `Item`=278503) OR (`Entry`=48181801 AND `Item`=278508) OR (`Entry`=48181801 AND `Item`=278510) OR (`Entry`=48181803 AND `Item`=278219) OR (`Entry`=48181803 AND `Item`=278272) OR (`Entry`=48181803 AND `Item`=278273) OR (`Entry`=48181803 AND `Item`=278275) OR (`Entry`=48181803 AND `Item`=278280) OR (`Entry`=48181803 AND `Item`=278546) OR (`Entry`=48181804 AND `Item`=278300) OR (`Entry`=48181804 AND `Item`=278307) OR (`Entry`=48181804 AND `Item`=278310) OR (`Entry`=48181804 AND `Item`=278311) OR (`Entry`=48181804 AND `Item`=278524) OR (`Entry`=48181805 AND `Item`=278313) OR (`Entry`=48181805 AND `Item`=278317) OR (`Entry`=48181805 AND `Item`=278318) OR (`Entry`=48181805 AND `Item`=278319) OR (`Entry`=48181805 AND `Item`=278541) OR (`Entry`=48181805 AND `Item`=278542) OR (`Entry`=48181806 AND `Item`=278389) OR (`Entry`=48181806 AND `Item`=278390) OR (`Entry`=48181806 AND `Item`=278412) OR (`Entry`=48181807 AND `Item`=278217) OR (`Entry`=48181807 AND `Item`=278236) OR (`Entry`=48181807 AND `Item`=278237) OR (`Entry`=48181807 AND `Item`=278238) OR (`Entry`=48181807 AND `Item`=278239) OR (`Entry`=48181807 AND `Item`=278240) OR (`Entry`=48181807 AND `Item`=278247) OR (`Entry`=48181807 AND `Item`=278248) OR (`Entry`=48181807 AND `Item`=278250) OR (`Entry`=48181807 AND `Item`=278253) OR (`Entry`=48181807 AND `Item`=278270) OR (`Entry`=48181807 AND `Item`=278271) OR (`Entry`=48181807 AND `Item`=278511) OR (`Entry`=48181807 AND `Item`=279484) OR (`Entry`=48181807 AND `Item`=279486) OR (`Entry`=48181808 AND `Item`=278545) OR (`Entry`=48181808 AND `Item`=279492) OR (`Entry`=48181809 AND `Item`=278229) OR (`Entry`=48181809 AND `Item`=278445) OR (`Entry`=48181809 AND `Item`=278453) OR (`Entry`=48181810 AND `Item`=278607) OR (`Entry`=48181810 AND `Item`=278615) OR (`Entry`=48181810 AND `Item`=278616) OR (`Entry`=48181810 AND `Item`=278656) OR (`Entry`=48181810 AND `Item`=278666) OR (`Entry`=48181811 AND `Item`=278661) OR (`Entry`=48181811 AND `Item`=278931) OR (`Entry`=48181811 AND `Item`=278933) OR (`Entry`=48181813 AND `Item`=278659) OR (`Entry`=48181813 AND `Item`=278660) OR (`Entry`=48181813 AND `Item`=278935) OR (`Entry`=48181813 AND `Item`=279496) OR (`Entry`=48181814 AND `Item`=278947) OR (`Entry`=48181814 AND `Item`=278961) OR (`Entry`=48181814 AND `Item`=279497));
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181800,0,278213,0,0,1,1,1,1,'Bandalar: Stormroot Bindings'),
(48181800,0,278214,0,0,1,1,1,1,'Bandalar: Rootbreaker Boots'),
(48181800,0,278215,0,0,1,1,1,1,'Bandalar: Drape of the Black Thorn'),
(48181800,0,278513,0,0,1,1,1,1,'Bandalar: Belt of Fallen Kingdoms'),
(48181801,0,278503,0,0,1,1,1,1,'Old Gloomlurker: Boots of Hidden Tracks'),
(48181801,0,278508,0,0,1,1,1,1,'Old Gloomlurker: Last Seer''s Handwraps'),
(48181801,0,278510,0,0,1,1,1,1,'Old Gloomlurker: Thunderwake Handguards'),
(48181803,0,278219,0,0,1,1,1,1,'Sylvestris Dusksong: Featherstorm Longbow'),
(48181803,0,278272,0,0,1,1,1,1,'Sylvestris Dusksong: Belt of Restorative Gales'),
(48181803,0,278273,0,0,1,1,1,1,'Sylvestris Dusksong: Roostkeeper''s Visage'),
(48181803,0,278275,0,0,1,1,1,1,'Sylvestris Dusksong: Cuirass of the Broken Oath'),
(48181803,0,278280,0,0,1,1,1,1,'Sylvestris Dusksong: Tempestwing Circlet'),
(48181803,0,278546,0,0,1,1,1,1,'Sylvestris Dusksong: Shockseed Amulet'),
(48181804,0,278300,0,0,1,1,1,1,'Anara Chillwind: Astral Bindings'),
(48181804,0,278307,0,0,1,1,1,1,'Anara Chillwind: Starshaper Vestments'),
(48181804,0,278310,0,0,1,1,1,1,'Anara Chillwind: Gauntlets of Lunar Resolve'),
(48181804,0,278311,0,0,1,1,1,1,'Anara Chillwind: Ring of Last Light'),
(48181804,0,278524,0,0,1,1,1,1,'Anara Chillwind: Moon Guard Warhelm'),
(48181805,0,278313,0,0,1,1,1,1,'Elder Minderel: Cowl of Winter''s Grace'),
(48181805,0,278317,0,0,1,1,1,1,'Elder Minderel: Shroud of Vitality'),
(48181805,0,278318,0,0,1,1,1,1,'Elder Minderel: Headdress of Enduring Faith'),
(48181805,0,278319,0,0,1,1,1,1,'Elder Minderel: Leggings of the White Summit'),
(48181805,0,278541,0,0,1,1,1,1,'Elder Minderel: Vest of Unshackled Beasts'),
(48181805,0,278542,0,0,1,1,1,1,'Elder Minderel: Dreamsap Wristguards'),
(48181806,0,278389,0,0,1,1,1,1,'Tracker Stillwind: Wildweave Pants'),
(48181806,0,278390,0,0,1,1,1,1,'Tracker Stillwind: Godhunter Grips'),
(48181806,0,278412,0,0,1,1,1,1,'Tracker Stillwind: Cloak of the Unerring'),
(48181807,0,278217,0,0,1,1,1,1,'Ancient of Decay: Wyr''raendor, the Rotcleaver'),
(48181807,0,278236,0,0,1,1,1,1,'Ancient of Decay: Robe of Withered Boughs'),
(48181807,0,278237,0,0,1,1,1,1,'Ancient of Decay: Mask of Festering Madness'),
(48181807,0,278238,0,0,1,1,1,1,'Ancient of Decay: Thornrot Treads'),
(48181807,0,278239,0,0,1,1,1,1,'Ancient of Decay: Grips of Fading Life'),
(48181807,0,278240,0,0,1,1,1,1,'Ancient of Decay: Rootbound Girdle'),
(48181807,0,278247,0,0,1,1,1,1,'Ancient of Decay: Hood of Twisted Renewal'),
(48181807,0,278248,0,0,1,1,1,1,'Ancient of Decay: Leggings of Forgotten Duty'),
(48181807,0,278250,0,0,1,1,1,1,'Ancient of Decay: Sporebloom Bracers'),
(48181807,0,278253,0,0,1,1,1,1,'Ancient of Decay: Fallen Grove Sabatons'),
(48181807,0,278270,0,0,1,1,1,1,'Ancient of Decay: Decayer''s Drape'),
(48181807,0,278271,0,0,1,1,1,1,'Ancient of Decay: Seed of Unreason'),
(48181807,0,278511,0,0,1,1,1,1,'Ancient of Decay: Kaldorei Resistance Leggings'),
(48181807,0,279484,0,0,1,1,1,1,'Ancient of Decay: Shawl of the Seventh Vision'),
(48181807,0,279486,0,0,1,1,1,1,'Ancient of Decay: Dynastic Breastplate'),
(48181808,0,278545,0,0,1,1,1,1,'Gharalis the Abyssal: Dawnbloom Bracers'),
(48181808,0,279492,0,0,1,1,1,1,'Gharalis the Abyssal: Boots of Gentle Rain'),
(48181809,0,278229,0,0,1,1,1,1,'Kathris the Haunted: Soulrip Staff'),
(48181809,0,278445,0,0,1,1,1,1,'Kathris the Haunted: Vambraces of Bound Spirit'),
(48181809,0,278453,0,0,1,1,1,1,'Kathris the Haunted: Whisperchain Amulet'),
(48181810,0,278607,0,0,1,1,1,1,'Chillhowl: Auroral Epaulets'),
(48181810,0,278615,0,0,1,1,1,1,'Chillhowl: Crown of the Hollow Queen'),
(48181810,0,278616,0,0,1,1,1,1,'Chillhowl: Winterhide Cinch'),
(48181810,0,278656,0,0,1,1,1,1,'Chillhowl: Snowrunners'),
(48181810,0,278666,0,0,1,1,1,1,'Chillhowl: Crystalstring Hornbow'),
(48181811,0,278661,0,0,1,1,1,1,'Well of Sorrow: Hexcalibur'),
(48181811,0,278931,0,0,1,1,1,1,'Well of Sorrow: Breastplate of the Drowned Moon'),
(48181811,0,278933,0,0,1,1,1,1,'Well of Sorrow: Riptide Pendant'),
(48181813,0,278659,0,0,1,1,1,1,'Khalith the Dreadspinner: Webwoven Sash'),
(48181813,0,278660,0,0,1,1,1,1,'Khalith the Dreadspinner: Twin Fang Mantle'),
(48181813,0,278935,0,0,1,1,1,1,'Khalith the Dreadspinner: Scarletfang Vest'),
(48181813,0,279496,0,0,1,1,1,1,'Khalith the Dreadspinner: Broodweaver''s Sabatons'),
(48181814,0,278947,0,0,1,1,1,1,'Elder Tangleclaw: Hands of the Ancestors'),
(48181814,0,278961,0,0,1,1,1,1,'Elder Tangleclaw: Earthshaker Sabatons'),
(48181814,0,279497,0,0,1,1,1,1,'Elder Tangleclaw: Warbelt of the Wildlord');
