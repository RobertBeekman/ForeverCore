-- Classic 1.60 Legacy trees reset at class trainers (ox1001001 and mansen, Discord 8 Dec, from the official realm): every class trainer
-- offers it apart from the talent reset, first reset 10 gold and more each time after (Player::GetNextClassicLegacyResetCost). The
-- option is shown only to the trainer's own class (Player::IsClassicLegacyResetGossipOption); the client then asks with its own
-- Legacy reset text and the price (RespecType Legacy). Each class trainer menu (a menu of a creature with a trainer class that has
-- the talent reset option, OptionNpc 11) gets it after its last option, GossipOptionID 2100000000 + menu.
-- ESTIMATED: the option text (no capture of the live wording yet). Safe to run again.
DELETE FROM `gossip_menu_option` WHERE `GossipOptionID` BETWEEN 2100000000 AND 2109999999;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT o.`MenuID`, 2100000000 + o.`MenuID`, MAX(o.`OptionID`) + 1, 0, 'I wish to reset my Legacy.', 0, 0, 0, 0, 0, NULL, 0, 0, NULL, 0, NULL, NULL, 0
FROM `gossip_menu_option` o
WHERE o.`MenuID` IN (SELECT g.`MenuID` FROM `creature_template_gossip` g JOIN `creature_template` t ON t.`entry` = g.`CreatureID` WHERE t.`trainer_class` > 0)
  AND o.`MenuID` IN (SELECT `MenuID` FROM (SELECT DISTINCT `MenuID` FROM `gossip_menu_option` WHERE `OptionNpc` = 11) talent_menus)
GROUP BY o.`MenuID`;
