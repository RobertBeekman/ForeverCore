-- Classic 1.60 Legacy trees reset at class trainers (Player::ResetClassicLegacyTrees): the price of the character's last reset and
-- when it was, so the next one costs more (Player::GetNextClassicLegacyResetCost). The row goes with the character
-- (Player::DeleteFromDB). Safe to run again.
CREATE TABLE IF NOT EXISTS `character_classic_legacy_reset` (
  `guid` bigint unsigned NOT NULL COMMENT 'characters.guid',
  `cost` int unsigned NOT NULL DEFAULT '0' COMMENT 'copper paid for the last reset',
  `time` bigint NOT NULL DEFAULT '0' COMMENT 'unix time of the last reset',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Classic Legacy trees reset price of a character';
