-- DBErrors on dev af191 (2026-12-06): npc_vendor lists item 25873 for Marniel Amberlight 15397, Sathren Azuredawn 16191, Onnis 16732
-- and Logan Daniel 17489, and the item does not exist: it is a later-expansion item that is neither in the WoW Forever client's
-- item data nor in our hotfixes. The four vendors (later-expansion NPCs with no spawn in our world) keep the rest of their lists.
-- Safe to run again.
DELETE FROM `npc_vendor` WHERE `item` = 25873 AND `entry` IN (15397, 16191, 16732, 17489);
