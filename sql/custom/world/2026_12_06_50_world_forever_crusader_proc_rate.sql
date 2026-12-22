-- Crusader procs on every hit (Discord #general, 2026-12-06). On the 71139 client the Crusader enchant puts the passive aura
-- 458112 "Crusader" on the player, and that aura triggers Holy Strength 20007 with a 100% proc chance and no procs-per-minute rate
-- (SpellAuraOptions 237995: ProcChance 100, SpellProcsPerMinuteID 0, ProcTypeMask 0x14 = auto attacks and melee abilities).
-- The vanilla rate in spell_enchant_proc_data (enchant 1900, 1 a minute, 2026_10_11_26) only applies to enchants that cast their
-- spell directly, so nothing slowed the aura down. Here the aura gets the vanilla rate of 1 a minute on the weapon's speed
-- (Aura::CalcProcChance), on melee hits only. Same kind of row as the Scented Runewood Brooch (2026_12_04_20). Safe to run again.
DELETE FROM `spell_proc` WHERE `SpellId` = 458112;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(458112,0,0,0,0,0,0,0,0,1,2,0,0,0,1,0,0,0);
