-- The Rune of Mazthoril does nothing (Discord bug-reports RU, 2026-12-06; The Matron Protectorate 5160). Stepping on the rune in the
-- Mazthoril cave (trap 176164) casts 17159 and the rune by Haleh (trap 176165) casts 17160. Both are "teleport units" to a place
-- kept in spell_target_position, and our world had no row for either, so the rune lit up and nobody moved (the core logs
-- "does not have a destination"). The places are the classic ones (AzerothCore spell_target_position, the same points the
-- vanilla cores use): 17159 up to Haleh's ledge, 17160 down into the cave, each a few yards off the other rune so it does not send
-- the player straight back. Safe to run again.
DELETE FROM `spell_target_position` WHERE `ID` IN (17159, 17160);
INSERT INTO `spell_target_position` (`ID`,`EffectIndex`,`OrderIndex`,`MapID`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`VerifiedBuild`) VALUES
(17159,0,0,1,6106.4,-4191.1,849.74,0.0201,0),
(17160,0,0,1,5904.2,-4045.9,596.43,0.0083,0);
