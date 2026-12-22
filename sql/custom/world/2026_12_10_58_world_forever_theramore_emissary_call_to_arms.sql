-- Stormwind: the Theramore Emissaries (268047, live 1.60 spawns from the official beta capture) stand on the exact spots the
-- Call to Arms emissaries use (Stormpike 15103, Silverwing 15102, League of Arathor 14991). While a Call to Arms runs, both
-- stood in one place and their banners went through each other. Blizzard reused those spawn points, so the Theramore Emissary
-- steps aside while a Call to Arms emissary stands there and comes back after.
-- A creature may only carry ONE negative event (every inactive event spawns its negative list again), so the spots that all
-- three Call to Arms use get event 121 = "any Call to Arms": every 7 days for 6240 minutes from 2020-05-01, the same times as
-- events 18 + 19 + 20 together (each runs 6240 minutes, every 21 days, a week apart). Safe to run more than once.
DELETE FROM `game_event` WHERE `eventEntry` = 121;
INSERT INTO `game_event` (`eventEntry`,`start_time`,`end_time`,`occurence`,`length`,`holiday`,`holidayStage`,`WorldStateId`,`description`,`world_event`,`announce`) VALUES
(121,'2020-05-01 00:00:01','2037-12-31 23:59:59',10080,6240,0,0,NULL,'Call to Arms (any battleground): Theramore Emissary steps aside',0,0);
DELETE FROM `game_event_creature` WHERE `guid` IN (21200349,21200350,21200351);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(-121,21200349), -- Trade District bank side: Stormpike, Silverwing and League of Arathor spot
(-18,21200350),  -- Stormwind Keep stairs: Stormpike spot only
(-121,21200351); -- Dwarven District: Stormpike, Silverwing and League of Arathor spot
