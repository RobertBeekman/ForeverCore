-- WoW Forever live realm: fixes from Karrz's live captures of 6 December 2026 12:20 and 20:10 (client 1.60.1.71309, ruRU, Night Elf
-- hunter: Scarlet Monastery, Krol'dok Stronghold, Dun Morogh, Wetlands, Elwynn, Stormwind, Dalaran). Only what live showed and our
-- world has differently. Safe to run again.

-- Creature factions live sends (each kind seen with one value only, standing in the world, not summoned, charmed or created by anyone).
-- The Kirin Tor of Dalaran (3562 / 3576 on live) are still left out, as in 2026_12_04_30: these captures are Alliance ones too.
UPDATE `creature_template` SET `faction`=11   WHERE `entry`=1748;                -- Highlord Bolvar Fordragon, ours 12
UPDATE `creature_template` SET `faction`=84   WHERE `entry`=6090;                -- Bartleby (his script still turns him hostile for the duel), ours 12
UPDATE `creature_template` SET `faction`=12   WHERE `entry`=255877;              -- Hunter Moore, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=16   WHERE `entry` IN (256797,260996);  -- Twilight Corrupter, Twilight Subjugator, ours 14 (as the Twilight Fanatic)
UPDATE `creature_template` SET `faction`=3659 WHERE `entry`=257250;              -- Marshal Ryan, ours 35
UPDATE `creature_template` SET `faction`=35   WHERE `entry`=262016;              -- Fallen Adventurer, ours 31
UPDATE `creature_template` SET `faction`=103  WHERE `entry`=263141;              -- Scaldaron, ours 38
UPDATE `creature_template` SET `faction`=875  WHERE `entry`=277689;              -- Drake Ekans, ours 16
