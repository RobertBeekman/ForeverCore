-- Dalaran (Alterac Mountains) NPCs whose faction template is not in the client.
-- 2026_12_11_68_world_forever_dalaran_npc_faction.sql (2026-12-11).
--
-- The startup check of dev (DBErrors.log, 11 Dec) lists 38 spawned creatures in and around Dalaran on map 0 with faction
-- template 2007 or 2027, which the 1.60 client does not have. The server then makes them faction 35 (friendly to
-- everyone). Live: Dalaran Citizen is hostile to the Horde and Archmage Lan'dalock / Archmage Timear are friendly to the
-- Alliance (Efficient Games creature records, build 1.60.1.71309; data from Efficient Games, https://efficient.games,
-- licensed under CC BY 4.0, https://creativecommons.org/licenses/by/4.0/; changed: only the reaction is used here).
-- That is faction template 76 (Dalaran: Alliance friends, Horde enemies), the one the Classic Dalaran NPCs here already use
-- (Archmage Ansirem Runeweaver 2543, Dalaran Summoner 2358).
-- Changes a creature only while it still has the missing template. Never edit this file once it is deployed: a later fix
-- is a new file. Running it again changes nothing.

UPDATE `creature_template` t
SET t.`faction` = 76
WHERE t.`faction` IN (2007, 2027)
  AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = t.`entry` AND c.`map` = 0);
