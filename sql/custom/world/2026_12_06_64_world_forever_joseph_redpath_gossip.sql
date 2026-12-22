-- The Battle of Darrowshire 5721 (Discord 6 Dec, 哲偉): at the end Joseph Redpath's spirit (10936) could not be talked to.
-- His script gives the quest credit on gossip hello and then lets the creature's own gossip menu show (VMaNGOS sends his text
-- itself), but 10936 had no creature_template_gossip row, so the client got an empty menu (menu 0, no text) and nothing opened.
-- Menu 3861 (npc_text 4713 / 4778) is his menu in the TrinityCore world data and no other creature uses it.
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 10936;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(10936,3861,0);
