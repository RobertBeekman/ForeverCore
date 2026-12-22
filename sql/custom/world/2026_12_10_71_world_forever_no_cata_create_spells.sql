-- New Undead characters cast Rigor Mortis (73523) and new Gnomes Irradiated Aura (80653) on creation: Cataclysm starting-zone spells
-- that the 1.60.1 client data does not have, so every such new character logged an unknown spell. Safe to run twice.
DELETE FROM `playercreateinfo_cast_spell` WHERE `spell` IN (73523, 80653);
