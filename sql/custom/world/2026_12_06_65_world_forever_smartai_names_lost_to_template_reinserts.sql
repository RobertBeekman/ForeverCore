-- Scripts that never ran: a later file deleted and re-inserted the template of an object or creature with an empty AIName (and, for the
-- crier, plain unit_flags), so the SmartAI rows an earlier file wrote for it were never used. Found from the Perfumed Note (Discord
-- 6 Dec, Bayshorian: "perfumed note wont let you complete quest in same room as dragon boss"), then by a search of the whole world DB
-- for smart_scripts whose owner has no AIName and no ScriptName. Each line names the file that set it and the file that wiped it.
-- The scripts themselves and every other value of those rows are untouched. Safe to run again.

-- Perfumed Note 630604 (Alcaz Prison): reading it gives "Read the note" 264861, needed to hand in The Secret Prison 95262 and The Honor
-- of the Kor'kron 95454 at the note. Set in 2026_11_27_25, wiped by the live layout 2026_11_27_40.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=630604 AND `ScriptName`='';

-- Stormwind Crier 269863: rides out after End of the Dark Horde 97883 and casts Might of Stormwind; must not be attackable.
-- Set in 2026_11_20_45 (AIName + unit_flags 0x300), wiped by 2026_11_20_70 (EG live npc templates).
UPDATE `creature_template` SET `AIName`='SmartAI', `unit_flags`=`unit_flags`|0x300 WHERE `entry`=269863 AND `ScriptName`='';

-- Ravasaur Juvenile 262689 / 262696 (Shaper's Terrace): the Ravasaur spell list. Set in 2026_11_23_32, wiped by 2026_11_25_81.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (262689,262696) AND `ScriptName`='';

-- Sunderbark 248709 (Hyjal, The Dying Ancients 92959): Entangling Roots in combat. Set in 2026_11_27_20, wiped by 2026_12_03_66.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=248709 AND `ScriptName`='';
