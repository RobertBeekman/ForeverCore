-- Hyjal Summit / Barrow Deeps early raids: the bosses' own live spells (client 71346 spell data; timers from DBM where it has
-- them, every other timer INFERRED and marked so). No invented mechanics: a boss only gets spells the client names for it.
-- Ancient of Decay (250076): Putrefaction 1258974, 8 s channel, first 24.6-28.3 s then every 49.3-53.3 s (DBM). Every second
-- it hits up to 3 players within 28 yd (1259290); each gets a missile (1259678) that lands as 1315449 and summons a Fungi
-- (274411), which casts Spore Explosion 1315458 (5 s cast, 8 yd) and goes. The dummy -> missile step and the boss's self-stun
-- are in the instance script (classic_instance_forever_raids.cpp). Putrid Strike 1258277, Rotting Breath 1258572 (120 degree
-- cone) and Mycosis 1258747 (3 players) are his other spells; their timers are INFERRED. Thornspike / Smash (borrowed) removed.
-- Fungi: no live row exists. Name from the spell data's summon; look INFERRED (invisible trigger model 11686, the explosion
-- carries the visual); cannot be attacked or selected (INFERRED). Spore Explosion damage is the client's base value (90);
-- DBM shows ~3.3k on live, so live scales it some way we do not have yet: left as the data gives it.
-- Other bosses, each gets more of its own spells (and loses a borrowed vanilla one where it now has its own):
--  Anara Chillwind 249787: Lunar Mark 1271351, Umbral Mark 1271352 (3 players each), Lunar Cascade 1288388.
--  The Wild King 8387015: Assimilation 1269532.
--  Gharalis the Abyssal 250075: Rotting Spit 1263738 (Shadow Bolt Volley 15245 / Mortal Strike 13737 removed).
--  Elder Tangleclaw 259904: Chain Lightning 1302131 (Thunderclap 15588 removed).
--  Del'lynar Songwood 8387025: Time Stop 1297966, Arcane Orb 1295764 (Multi-Shot 21390 removed).
--  Chillhowl 259867: Snowlder Toss 1302770, first 15.4 s then every 18-21 s (DBM).
--  Ravus 8387023 / Darlissa 8387024: Eternal Bondage 1292353 / 1292357; Sylvestris 257638 / Stormwraith 8387004: Everlasting
--  Bond 1272446 / 1272371. Each casts its bond on the other when the fight starts: every hit on one also hits the other (the
--  client spell is a 100% damage share), so the pair dies together. Who casts which of the two ids is INFERRED.
-- Safe to run again.

-- Fungi
DELETE FROM `creature_template` WHERE `entry` = 274411;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(274411,0,0,'Fungi',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554434,0,0,0,0,10,0,'SmartAI',0,1.0,0,0,0,0,1,0,0,'',NULL,0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 274411;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(274411,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` = 274411;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(274411,0,11686,1.0,1.0,0);
DELETE FROM `creature_classic_level` WHERE `entry` = 274411;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(274411,60,60);
DELETE FROM `creature_classic_stats` WHERE `entry` = 274411;
INSERT INTO `creature_classic_stats` (`entry`,`health_multiplier`,`mana_multiplier`,`armor_multiplier`,`damage_multiplier`,`damage_variance`) VALUES
(274411,1,1,1,1,0.14);

-- instance script spell hooks (Putrefaction)
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1258974,1259290) AND `ScriptName` IN ('classic_aura_ancient_of_decay_putrefaction_channel','classic_spell_ancient_of_decay_putrefaction');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1258974,'classic_aura_ancient_of_decay_putrefaction_channel'),
(1259290,'classic_spell_ancient_of_decay_putrefaction');

-- the bonds only land on the partner
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (1292353,1292357,1272446,1272371);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1292353,0,0,31,0,3,8387024,0,0,0,0,'','Eternal Bondage (Ravus) - only Darlissa'),
(13,1,1292357,0,0,31,0,3,8387023,0,0,0,0,'','Eternal Bondage (Darlissa) - only Ravus'),
(13,1,1272446,0,0,31,0,3,8387004,0,0,0,0,'','Everlasting Bond (Sylvestris) - only Stormwraith'),
(13,1,1272371,0,0,31,0,3,257638,0,0,0,0,'','Everlasting Bond (Stormwraith) - only Sylvestris');

-- SmartAI
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (250076,274411,250075);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259904 AND `id` = 1;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387025 AND `id` IN (0,2);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 249787 AND `id` IN (2,3,4);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387015 AND `id` = 2;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 259867 AND `id` = 2;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (8387023,257638,8387004) AND `id` = 1;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 8387024 AND `id` = 2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250076,0,0,0,'',0,0,100,0,24600,28300,49300,53300,0,'',11,1258974,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Putrefaction (DBM timers)'),
(250076,0,1,0,'',0,0,100,0,6000,9000,9000,12000,0,'',11,1258277,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Putrid Strike on victim (timer INFERRED)'),
(250076,0,2,0,'',0,0,100,0,12000,16000,18000,22000,0,'',11,1258572,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Rotting Breath at victim (timer INFERRED)'),
(250076,0,3,0,'',0,0,100,0,16000,20000,30000,35000,0,'',11,1258747,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ancient of Decay - Mycosis (timer INFERRED)'),
(274411,0,0,1,'',54,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungi - rooted on summon'),
(274411,0,1,0,'',61,0,100,0,0,0,0,0,0,'',11,1315458,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungi - Spore Explosion'),
(274411,0,2,0,'',54,0,100,0,0,0,0,0,0,'',41,7000,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Fungi - gone after the explosion (INFERRED)'),
(250075,0,0,0,'',0,0,100,0,6000,10000,10000,14000,0,'',11,1263738,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Gharalis the Abyssal - Rotting Spit on a random target (timer INFERRED)'),
(259904,0,1,0,'',0,0,100,0,8000,12000,12000,16000,0,'',11,1302131,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Elder Tangleclaw - Chain Lightning on a random target (timer INFERRED)'),
(8387025,0,0,0,'',0,0,100,0,8000,12000,10000,14000,0,'',11,1295764,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Arcane Orb on a random target (timer INFERRED)'),
(8387025,0,2,0,'',0,0,100,0,20000,25000,30000,35000,0,'',11,1297966,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Del''lynar Songwood - Time Stop (timer INFERRED)'),
(249787,0,2,0,'',0,0,100,0,6000,8000,15000,18000,0,'',11,1271351,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Mark (timer INFERRED)'),
(249787,0,3,0,'',0,0,100,0,13000,15000,15000,18000,0,'',11,1271352,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Umbral Mark (timer INFERRED)'),
(249787,0,4,0,'',0,0,100,0,30000,35000,40000,45000,0,'',11,1288388,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Anara Chillwind - Lunar Cascade (timer INFERRED)'),
(8387015,0,2,0,'',0,0,100,0,15000,20000,20000,25000,0,'',11,1269532,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'The Wild King - Assimilation on a random target (timer INFERRED)'),
(259867,0,2,0,'',0,0,100,0,15400,15400,18000,21000,0,'',11,1302770,0,0,0,0,0,0,'',5,0,0,0,0,'',0,0,0,0,'Chillhowl - Snowlder Toss at a random target (DBM timers)'),
(8387023,0,1,0,'',4,0,100,0,0,0,0,0,0,'',11,1292353,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ravus - Eternal Bondage on Darlissa on aggro'),
(8387024,0,2,0,'',4,0,100,0,0,0,0,0,0,'',11,1292357,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Darlissa - Eternal Bondage on Ravus on aggro'),
(257638,0,1,0,'',4,0,100,0,0,0,0,0,0,'',11,1272446,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sylvestris Dusksong - Everlasting Bond on Stormwraith on aggro'),
(8387004,0,1,0,'',4,0,100,0,0,0,0,0,0,'',11,1272371,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Stormwraith - Everlasting Bond on Sylvestris on aggro');
