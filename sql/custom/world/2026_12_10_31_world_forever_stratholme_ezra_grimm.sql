-- WoW Forever hotfix 9 Dec: "Premium Grimm Tobacco should now reliably spawn Ezra Grimm". Chest 176248 fires event 5225 when opened;
-- nothing handled it, so Ezra Grimm (11058, quest 5214) never appeared.
DELETE FROM `event_script_names` WHERE `Id`=5225;
INSERT INTO `event_script_names` (`Id`,`ScriptName`) VALUES (5225,'classic_event_stratholme_premium_grimm_tobacco');
