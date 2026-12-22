-- New Troll characters cast Summon Zuni (Lvl 1) (91404) on creation: a Cataclysm Echo Isles starting-zone spell that the 1.60.1 client
-- data does not have, so every new Troll logged an unknown spell. Classic Trolls start in the Valley of Trials without Zuni.
-- Safe to run twice.
DELETE FROM `playercreateinfo_cast_spell` WHERE `spell` = 91404;
