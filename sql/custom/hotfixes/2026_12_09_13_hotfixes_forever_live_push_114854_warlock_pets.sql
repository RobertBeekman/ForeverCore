-- WoW Forever: live hotfix push 114854 (8 December 2026): Warlock Pet Scaling 416189 gets effect 20 (record 1377933), auto attack
-- damage -20%, like Hunter Pet Scaling's effect 19 in 2026_12_09_10. Blizzard's 8 Dec hotfix notes list it for Warlock pets too
-- ("Pet auto attack damage reduced by 20%."). Taken from the public live hotfix cache (9 December 20:59 UTC, build 71346) with
-- tools/full_forever/live_hotfix_sql.py, Blizzard's values unchanged. hotfix_data 2115716.
DELETE FROM `spell_effect` WHERE `ID` IN (1377933);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1377933,344,0,20,6,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,-20,0,0,0,0,0,0,0,0,0,0,1,0,416189,71346);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2115716 AND 2115719;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((4030871717,1377933));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2115716,1397835716,4030871717,1377933,1,71346);
