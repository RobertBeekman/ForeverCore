-- Poor Copper Vein 562111 (WoW Forever node in the starting zones) had no Russian name, so ruRU clients showed it in English
-- (GitHub #53, Coldridge Valley screenshot). Name from Wowhead Forever ruRU (wowhead.com/forever/ru/object=562111). Only added when
-- missing. Safe to run again.
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`)
SELECT 562111, 'ruRU', 'Скудная медная жила', '', '', 0 FROM DUAL
WHERE EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 562111)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_template_locale` WHERE `entry` = 562111 AND `locale` = 'ruRU');
