-- Forever camping, part 2 (Discord, Sagiroth 2026-12-10): the Fishing Hut, Arcane Forge, Toxin Study and Plague Doctor's Laboratory
-- had no gameobject template, so their placement spells made nothing; the Seed Hybridizer had no creature template.
-- The Repair Bot (1307385) and Seed Hybridizer (1307387) get the camp feature placement script: they count toward the campfire's
-- limit and replace a Reagent Bot / an Incense Candle ("May be placed over ... to replace it", client spell texts).
-- Object and creature properties are transcribed from Efficient Games EG Link captures, licensed under CC BY 4.0.
-- https://efficient.games/ | https://creativecommons.org/licenses/by/4.0/
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/e71b7c8871241cdbdfca149fbffeb488b1cb8dfc/data/wowf/1.60.1.71309/object_details.enUS.json
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/e71b7c8871241cdbdfca149fbffeb488b1cb8dfc/data/wowf/1.60.1.71139/object_details.enUS.json
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/e71b7c8871241cdbdfca149fbffeb488b1cb8dfc/data/wowf/1.60.1.71309/creature_details.enUS.json
-- Not in any capture yet: the Repair Bot creature (254695, summoned by 1307385) and the loot of the three chests (139224, 139214,
-- 139217); they are left for when there is data.

DELETE FROM `gameobject_template` WHERE `entry` IN (612091,612092,612110,612143);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data2`,`Data4`,`Data5`,`Data9`,`Data17`,`Data20`,`VerifiedBuild`) VALUES
(612091,3,125623,'Toxin Study',1.25,93,139214,300000,3,3,10,0,4104,71139),
(612092,3,116312,'Fishing Hut',0.75,93,139224,300000,3,3,10,151885,4096,71309),
(612110,3,125624,'Plague Doctor''s Laboratory',1.0,93,139217,300000,3,3,10,0,4104,71139),
(612143,8,125490,'Arcane Forge',0.875,2266,10,0,0,0,0,0,0,71309);

-- Seed Hybridizer: the capture gives type, class, flags, difficulty and model. Faction and the unit flags follow the Reagent Bot,
-- the other summoned camp feature. How players use it (multiplying seeds) is not in the capture, so it has no npcflag yet.
DELETE FROM `creature_template` WHERE `entry`=260105;
INSERT INTO `creature_template` (`entry`,`name`,`faction`,`npcflag`,`BaseAttackTime`,`RangeAttackTime`,`unit_class`,`unit_flags`,`unit_flags2`,
    `type`,`flags_extra`,`VerifiedBuild`) VALUES
(260105,'Seed Hybridizer',35,0,2000,2000,8,768,2048,10,64,71309);

DELETE FROM `creature_template_difficulty` WHERE `Entry`=260105 AND `DifficultyID`=0;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`HealthModifier`,`ManaModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`VerifiedBuild`) VALUES
(260105,0,1,1,343300,1207959552,67108864,71309);

DELETE FROM `creature_template_model` WHERE `CreatureID`=260105 AND `Idx`=0;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(260105,0,142196,1,1,71309);

DELETE FROM `spell_script_names` WHERE `spell_id` IN (1307385,1307387) AND `ScriptName`='classic_spell_camp_feature_placement';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1307385,'classic_spell_camp_feature_placement'),
(1307387,'classic_spell_camp_feature_placement');
