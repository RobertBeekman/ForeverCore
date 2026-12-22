-- Quick Getaway (rogue talent 1310728): "increases your movement speed by $s2% for $1329282d after Sapping a target". Its client proc flags
-- are only "cast successful", which the proc system does not narrow by spell, so every cast the rogue made (Stealth included) gave the
-- speed (Discord 12-06, dmnyks). The speed now comes only from a Sap (rogue family flag 0x80, ranks 6770 2070 11297) that lands.
DELETE FROM `spell_proc` WHERE `SpellId` = 1310728;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `SpellFamilyMask3`,
`ProcFlags`, `ProcFlags2`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(1310728, 0, 8, 0x80, 0, 0, 0, 0x10010, 0, 0x4, 0x2, 0, 0, 0x1, 0, 100, 0, 0); -- Quick Getaway: a landed Sap (melee ability or harmful spell, no damage, hit phase); effect 0 (extra Sap target) never procs
