-- Lord Kazzak (12397, Blasted Lands) and Azuregos (6109, Azshara) are not up on live Forever:
-- like the Emerald Dragons they only came out for the beta farewell event. Put their one
-- spawn each under game event 66, which 2026_12_11_90 already parked (never starts), so all
-- the farewell world bosses switch off and on together.
DELETE FROM `game_event_creature` WHERE `guid` IN (20052349,20156950);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(66,20052349), -- Azuregos
(66,20156950); -- Lord Kazzak
