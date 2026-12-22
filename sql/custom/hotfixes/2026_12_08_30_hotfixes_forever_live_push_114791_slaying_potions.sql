-- Forever live push 114791 (DBCache 71309, Karrz's cache of 8 Dec): Potion of Beast Slaying 1252559 and Potion of Demon Slaying 11406 get a
-- second effect, +180 ranged attack power against beasts / demons (aura 131, SPELL_AURA_MOD_RANGED_ATTACK_POWER_VERSUS), so they work for
-- hunters too; before they raised only melee attack power (aura 102). The same cache's other new pushes need nothing: 114693 re-sends
-- QuestV2 97267 unchanged (in 2026_12_04_10) and hides QuestV2CliTask 97267, 114694 hides SpellScript 4454 and 114715 hides
-- CreatureDifficulty 12580 / CreatureImmunities 2605 (status 3, client side; the server reads creature immunities from the world DB).
DELETE FROM `spell_effect` WHERE `ID` IN (1377987,1377988);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1377987,131,0,1,6,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,180,0,0,1,0,0,0,0,0,0,0,1,0,1252559,71309),
(1377988,131,0,1,6,0,0,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,180,0,0,4,0,0,0,0,0,0,0,1,0,11406,71309);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2115300 AND 2115309;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((4030871717,1377987),(4030871717,1377988));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2115300,1397835300,4030871717,1377987,1,71309),
(2115301,1397835301,4030871717,1377988,1,71309);
