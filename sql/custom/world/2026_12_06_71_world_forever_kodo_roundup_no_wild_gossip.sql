-- Kodo Roundup (5561), row 585: wild Aged/Dying/Ancient Kodos showed a talk option before they were tamed.
-- Only a tamed kodo that has reached Smeed Scrabblescrew is talked to; npc_aged_dying_ancient_kodo adds the gossip flag itself then.
UPDATE `creature_template` SET `npcflag` = `npcflag` & ~1 WHERE `entry` IN (4700, 4701, 4702);
