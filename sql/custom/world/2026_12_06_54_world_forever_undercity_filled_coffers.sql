-- The Filled Containment Coffers in the Undercity alchemist shop are always there (Discord bug-reports, 2026-12-06; mage quest
-- Investigate the Alchemist Shop 1960). They are not world objects: a coffer appears where a player traps a Rift Spawn 6492 (the
-- Containment Coffer 122088 the player places casts 9012 on the stunned Rift Spawn, which casts 9010, summon object 103574, and
-- leaves; Rift Spawn SmartAI ids 7-13). The beta sniff import (2026_10_03_00) caught seven of those summoned coffers while players
-- were doing the quest and made them permanent spawns, so anyone could loot the quest item without trapping anything.
-- Safe to run again.
DELETE FROM `gameobject` WHERE `guid` BETWEEN 21200677 AND 21200683 AND `id` = 103574;
