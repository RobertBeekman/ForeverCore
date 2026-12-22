-- More scripts that never ran, same cause as 2026_12_06_65: Everlake's missing mob spells (2026_11_29_50, part
-- 2026_11_28_102_world_everlake_missing_mob_spells) gave these two creatures their live spells and set AIName SmartAI; a later
-- live template file then deleted and re-inserted their templates with an empty AIName, so they only meleed. Found by the dev
-- check after 2026_12_06_65 (smart_scripts owners with no AIName and no ScriptName). The other creatures that check lists are
-- old upstream rows from the baseline, not ours, and stay as they are.
-- Only a creature that still has its SmartAI rows gets the AIName back. Safe to run again.

-- Witherbark Goliath 218032: Enrage 3019 at 30% health. Wiped by 2026_11_30_42 (live creature templates 1129).
-- Tainted Hyjal Stag 248042: Enrage 8599 at 30% health. Wiped by 2026_12_02_25 (live Hyjal templates 1202).
UPDATE `creature_template` SET `AIName`='SmartAI'
WHERE `entry` IN (218032,248042) AND `AIName`='' AND `ScriptName`=''
  AND `entry` IN (SELECT `entryorguid` FROM `smart_scripts` WHERE `source_type`=0);
