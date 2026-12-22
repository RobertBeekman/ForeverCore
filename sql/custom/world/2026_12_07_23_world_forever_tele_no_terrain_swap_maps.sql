-- .tele DalaranCityForever (map 2980) and ScarletRaidPhase (map 2868) went to maps that are only terrain swaps of Eastern Kingdoms
-- (Map.db2 ParentMapID 0): the client crashed while loading, and again at every login until the character was moved (Discord,
-- wook1334, 2026-12-07). Their points were guesses (middle of the terrain), not places on live. The core now refuses such
-- teleports too (Player::TeleportTo).
DELETE FROM `game_tele` WHERE `id` IN (2330, 2334) AND `name` IN ('ScarletRaidPhase', 'DalaranCityForever');
