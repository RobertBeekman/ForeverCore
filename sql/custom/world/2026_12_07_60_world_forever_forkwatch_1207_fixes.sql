-- Fork watch 12-07: small world fixes seen in Everlake core (GPL) and iDarush's ForeverCore (GPL-2.0), with thanks. Safe to run again.

-- 1) Blackrock Depths: A Crumpled Up Note (11446) starts the Alliance quest 4264. WoW Forever hotfix of 3 December 2026: it no
--    longer drops for Horde. Every loot row of the note gets a team condition (6, 469 = Alliance) in ElseGroup 0, next to the
--    quest 4242 conditions already there. The note starts its quest, so no row may be quest-required (those never drop).
--    From Everlake core a693f276 + c9ffacf7.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` IN (1, 10) AND `SourceEntry` = 11446 AND `SourceId` = 0 AND `ElseGroup` = 0
    AND `ConditionTypeOrReference` = 6 AND `ConditionTarget` = 0 AND `ConditionValue1` = 469;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT DISTINCT 1, `Entry`, 11446, 0, 0, 6, 0, 469, 0, 0, '', 0, 0, 0, '', 'A Crumpled Up Note - Alliance only'
FROM `creature_loot_template` WHERE `ItemType` = 0 AND `Item` = 11446;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT DISTINCT 10, `Entry`, 11446, 0, 0, 6, 0, 469, 0, 0, '', 0, 0, 0, '', 'A Crumpled Up Note - Alliance only'
FROM `reference_loot_template` WHERE `ItemType` = 0 AND `Item` = 11446;
UPDATE `creature_loot_template` SET `QuestRequired` = 0 WHERE `ItemType` = 0 AND `Item` = 11446 AND `QuestRequired` <> 0;
UPDATE `reference_loot_template` SET `QuestRequired` = 0 WHERE `ItemType` = 0 AND `Item` = 11446 AND `QuestRequired` <> 0;

-- 2) Stormwind: Reginald Windsor (12580, The Great Masquerade escort). WoW Forever hotfix of 3 December 2026: immune to Sap and other
--    loss of control, so the escort cannot be stalled. Mechanics charm, disoriented, fear, sleep, stun, freeze, knockout, polymorph,
--    banish, horror, sapped (mask 1090941990), added to any immunities he already has, in row 5000000 + entry. From Everlake core c55da646.
REPLACE INTO `creature_immunities` (`ID`, `SchoolMask`, `DispelTypeMask`, `MechanicsMask`, `Effects`, `Auras`, `ImmuneAoE`, `ImmuneChain`, `Comment`)
SELECT 5000000 + t.`entry`, COALESCE(i.`SchoolMask`, 0), COALESCE(i.`DispelTypeMask`, 0), COALESCE(i.`MechanicsMask`, 0) | 1090941990,
    COALESCE(i.`Effects`, ''), COALESCE(i.`Auras`, ''), COALESCE(i.`ImmuneAoE`, 0), COALESCE(i.`ImmuneChain`, 0), CONCAT('Forever ', t.`name`, ': crowd control')
FROM `creature_template` t
LEFT JOIN `creature_immunities` i ON i.`ID` = t.`CreatureImmunitiesId`
WHERE t.`entry` = 12580;
UPDATE `creature_template` SET `CreatureImmunitiesId` = 5000000 + `entry` WHERE `entry` = 12580;

-- 3) Zephras Isle: Mark of Akir (1254832, the Falaath Village disguise) never came off, so the cultists stayed friendly and Havoc in the
--    Highlands (92550) could not be done. spell_area AUTOREMOVE (flag 2): it goes when Among the Faithful (92528) is rewarded, or when
--    92550 is accepted (for characters already past 92528). From iDarush's ForeverCore 6704de41.
DELETE FROM `spell_area` WHERE `spell` = 1254832 AND `area` = 0 AND `quest_start` IN (92528, 92550);
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `gender`, `flags`, `quest_start_status`, `quest_end_status`) VALUES
(1254832, 0, 92528, 0, 0, 0, 2, 2, 43, 11),
(1254832, 0, 92550, 0, 0, 0, 2, 2, 1, 11);

-- 4) Tears of the Lady (94485): Lady's Tear Moss (619450) stayed on the tree after loot. Chest flags Consumable | ForceSingleLooter
--    (4097), as the other gather nodes. From iDarush's ForeverCore 7f0dce97.
UPDATE `gameobject_template` SET `Data20` = 4097 WHERE `entry` = 619450 AND `Data20` = 4096;
