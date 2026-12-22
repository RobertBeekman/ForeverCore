-- WoW Forever: two chance-on-hit rates that live measured lower than the vanilla rates we use (wowsims/forever, MIT, docs/evidence
-- EV-0277 and EV-0278).
-- Demonslaying (weapon enchant 912, Smite Demon 13907): 1.2 a minute on live. TrinityCore's spell_enchant_proc_data row is the vanilla
-- 6 a minute (cMaNGOS classic-db spell_proc_item_enchant has the same 6). The rate goes on the weapon's speed (GetPPMProcChance), and
-- Smite Demon itself only hits demons.
-- The Needler (13060, Wound 16405): 2.6 a minute on live (vanilla 3). Wound's aura options carry proc chance 101 with no per-minute
-- record in the 1.60 client data, so with SpellPPMChance 0 (2026_10_11_25) the server fell back to the weapon speed rate, about 1.1 a
-- minute. Safe to run again.
DELETE FROM `spell_enchant_proc_data` WHERE `EnchantID` = 912;
INSERT INTO `spell_enchant_proc_data` (`EnchantID`,`Chance`,`ProcsPerMinute`,`HitMask`,`AttributesMask`) VALUES
(912,0,1.2,0,0);
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(13060,2.6)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
