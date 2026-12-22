-- Helcular's Remains (2433, Southshore, Hillsbrad Foothills): Discord bug post (TheOlz, 11 Dec): "the Helcular's Revenge quest event
-- runs all the time". 2026_12_04_30 part 6 took one Helcular's Remains seen on live (3 Dec capture) as a standing spawn (48176006,
-- 300 s respawn). It is the quest's summon: Helcular's Grave (GO script classic_go_helcular_s_grave) raises him when a player
-- hands in Helcular's Revenge, and his SmartAI yells on spawn, walks path 19465 and despawns at its end. As a standing spawn he
-- came back every 5 minutes, yelled "Revenge shall be mine at last!" over Southshore and walked the path again. The 1 December
-- capture (sniff-1201-1257-facts.txt point 5) already had him as a quest summon only. The summon on hand-in is unchanged.
-- Safe to run again.
DELETE FROM `creature` WHERE `guid` = 48176006 AND `id` = 2433;
DELETE FROM `creature_addon` WHERE `guid` = 48176006;
