-- DBErrors on dev af190 (2026-12-06): "creature ... with equipment_id 1 not found in table creature_equip_template" for the Stormwind
-- transmogrifier Fyrenz Vishonar 270581, and the same for every spawn whose equipment row does not exist (most from the beta sniff
-- import 2026_10_03_00, which wrote equipment_id 1 for each spawn). The core already loads such spawns with no equipment; here the
-- spawns say so themselves, so the log only shows real problems. A spawn whose creature has the equipment row is not touched.
-- Safe to run again.
UPDATE `creature` c
SET c.`equipment_id` = 0
WHERE c.`equipment_id` > 0
  AND NOT EXISTS (SELECT 1 FROM `creature_equip_template` e WHERE e.`CreatureID` = c.`id` AND e.`ID` = c.`equipment_id`);
