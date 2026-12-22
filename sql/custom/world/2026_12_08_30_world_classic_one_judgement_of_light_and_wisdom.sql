-- One Judgement of Light and one Judgement of Wisdom per target, whichever paladin judged (spell_group 1400930 / 1400931, exclusive).
-- The 1.60 client data has no rank chains (SkillLineAbility SupercedesSpell is 0), so two paladins' different ranks of the same judgement
-- did not replace each other the way one rank does: both debuffs stayed on the enemy, each procced on every hit, and each proc healed or
-- paid mana once per copy on the target, so a hit could pay two or four times. One paladin already kept one judgement (per-caster rule).
-- The newest judgement of a kind replaces the older one, as re-judging does. Lead: wowsims/forever (MIT) 4cd0478bf, one copy rolls.
-- Safe to run again.
DELETE FROM `spell_group` WHERE `id` IN (1400930,1400931);
INSERT INTO `spell_group` (`id`,`spell_id`) VALUES
(1400930,20185),(1400930,20344),(1400930,20345),(1400930,20346),
(1400931,20186),(1400931,20354),(1400931,20355);
DELETE FROM `spell_group_stack_rules` WHERE `group_id` IN (1400930,1400931);
INSERT INTO `spell_group_stack_rules` (`group_id`,`stack_rule`) VALUES
(1400930,1),
(1400931,1);
