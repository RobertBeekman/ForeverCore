-- Blessing of Salvation and Blessing of Light (and their Greater versions) are not in WoW Forever: no live trainer teaches
-- them and the live client (1.60.1.71346) has no spell data for them any more (Blizzard launch notes: "Salvation, Mass
-- Salvation, and Revoke have been removed for launch."). world 2026_12_11_30 takes them off our trainers; this takes them
-- out of the spellbooks of characters who already bought them, so nobody keeps a blessing live players cannot have.
-- The removed rows are kept in character_spell_removed_1211 first. Safe to run again.
CREATE TABLE IF NOT EXISTS `character_spell_removed_1211` LIKE `character_spell`;
INSERT IGNORE INTO `character_spell_removed_1211`
SELECT * FROM `character_spell` WHERE `spell` IN (1038, 25895, 19977, 19978, 19979, 25890);
DELETE FROM `character_spell` WHERE `spell` IN (1038, 25895, 19977, 19978, 19979, 25890);
