-- Krol'dok Warplate Pauldrons 287014, the fifth piece of the Krol'dok Battlegear (item set 2135), dropped from nothing. The other two
-- trash pieces, gauntlets 287012 and legplates 287013, are in since 2026_11_22_72; the pauldrons were left out.
-- On live they drop from the same kinds of trash in and before Krol'dok Stronghold, plus Zalfan Moonshadow 268423.
-- Source: which creatures: outof.games WoW Forever, item 287014 (drop, 13 sources). Chance: Icy Veins' WoW Forever database for Krol'dok
-- Centurion (0.86%) and Zalfan Moonshadow (0.69%). For the other eleven no rate was found: they get the lower of the two chances that
-- the same creature has for the gauntlets and the legplates ("estimate" in the comment). Safe to run twice.

-- old state: no such rows, undo: the DELETE
DELETE FROM `creature_loot_template` WHERE `ItemType` = 0 AND `Item` = 287014
  AND `Entry` IN (257885, 257888, 257900, 258038, 258040, 258042, 258100, 258102, 258104, 258687, 262065, 262067, 268423);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(257885, 0, 287014, 0.86, 0, 1, 0, 1, 1, 'Krol''dok Centurion: Krol''dok trash item (Icy Veins WoW Forever rate)'),
(268423, 0, 287014, 0.69, 0, 1, 0, 1, 1, 'Zalfan Moonshadow: Krol''dok trash item (Icy Veins WoW Forever rate)'),
(257888, 0, 287014, 0.75, 0, 1, 0, 1, 1, 'Krol''dok Shaman: Krol''dok trash item (estimate, as the gauntlets)'),
(257900, 0, 287014, 1.21, 0, 1, 0, 1, 1, 'Redridge Prisoner: Krol''dok trash item (estimate, as the gauntlets)'),
(258038, 0, 287014, 0.49, 0, 1, 0, 1, 1, 'Shadowhide Bully: Krol''dok trash item (estimate, as the gauntlets)'),
(258040, 0, 287014, 0.74, 0, 1, 0, 1, 1, 'Shadowhide Curseweaver: Krol''dok trash item (estimate, as the legplates)'),
(258042, 0, 287014, 0.85, 0, 1, 0, 1, 1, 'Twilight Grunt: Krol''dok trash item (estimate, as the legplates)'),
(258100, 0, 287014, 0.97, 0, 1, 0, 1, 1, 'Twilight Warlock: Krol''dok trash item (estimate, as the gauntlets)'),
(258102, 0, 287014, 0.88, 0, 1, 0, 1, 1, 'Twilight Outrider: Krol''dok trash item (estimate, as the gauntlets)'),
(258104, 0, 287014, 0.84, 0, 1, 0, 1, 1, 'Twilight Lieutenant: Krol''dok trash item (estimate, as the legplates)'),
(258687, 0, 287014, 1.35, 0, 1, 0, 1, 1, 'Krol''dok Brute: Krol''dok trash item (estimate, as the gauntlets)'),
(262065, 0, 287014, 0.68, 0, 1, 0, 1, 1, 'Riding Wolf: Krol''dok trash item (estimate, as the gauntlets)'),
(262067, 0, 287014, 0.57, 0, 1, 0, 1, 1, 'Twilight Peon: Krol''dok trash item (estimate, as the gauntlets)');
