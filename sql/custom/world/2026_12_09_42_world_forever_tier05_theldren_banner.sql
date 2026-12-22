-- t05-1209 r3: The Challenge (quest 9015). Two event scripts ran at once when the Banner of Provocation (GO 181058) was planted:
-- 1. Our Classic C++ (classic_spell_brd_summon_thelrin_dnd + classic_npc_grimstone): the banner marks the challenger, and the
--    next Ring of Law fight ends with Theldren and four of his gladiators instead of the usual boss.
-- 2. An older SmartAI on the banner itself: four gladiators at once, then Theldren once a GO counter reaches 4. Six of the eight
--    gladiators run our C++ AI, so their SmartAI "add +1 to the counter on death" never runs and Theldren never came.
-- On dev (r2) the banner put four gladiators in the ring at once and Theldren never appeared. The C++ event is the one the Classic
-- instance is built around (Grimstone, kill credit 16166, Arena Spoils chest), so the banner's own SmartAI goes. Safe to run again.

UPDATE `gameobject_template` SET `AIName` = '' WHERE `entry` = 181058;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 181058 AND `source_type` = 1;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (18105800, 18105801) AND `source_type` = 9;
