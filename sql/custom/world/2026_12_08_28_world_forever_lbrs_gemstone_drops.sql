-- Lower Blackrock Spire, Seal of Ascension 4742: the three gemstones (_barselon_, Discord 12-08: "they don't drop"). Ours are the
-- VMaNGOS rates, Gemstone of Spirestone 12336 25% from Highlord Omokk 9196, Gemstone of Smolderthorn 12335 20% from War Master
-- Voone 9237, Gemstone of Bloodaxe 12337 30% from Overlord Wyrmthalak 9568. They drop for anyone (not quest-only), so Wowhead
-- Forever's counts are the live rate: 1973 of 6183 Omokk kills (31.9%), 1870 of 5720 Voone kills (32.7%), 1520 of 4144 Wyrmthalak
-- kills (36.7%). Safe to run again.
UPDATE `creature_loot_template` SET `Chance` = 31.9 WHERE `Entry` = 9196 AND `ItemType` = 0 AND `Item` = 12336;
UPDATE `creature_loot_template` SET `Chance` = 32.7 WHERE `Entry` = 9237 AND `ItemType` = 0 AND `Item` = 12335;
UPDATE `creature_loot_template` SET `Chance` = 36.7 WHERE `Entry` = 9568 AND `ItemType` = 0 AND `Item` = 12337;
