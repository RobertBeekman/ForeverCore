-- Classic 1.60 legacy talents: the class trainers' talent menu (4461) shows the class talents reset and the legacy talents reset,
-- in that order, as the official Forever client does (the dual specialization stays in the trainer's first menu, 4469). The legacy
-- option uses the talent icon (OptionNpc 11) and GossipOptionID 97000001: Player::OnGossipSelect resets the Legacy trees for
-- 100000 copper (10 gold), the gossip box price.
DELETE FROM `gossip_menu_option` WHERE `MenuID` = 4461 AND `GossipOptionID` = 95004461;
INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `OptionBroadcastTextID`, `Language`, `Flags`, `ActionMenuID`, `ActionPoiID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `VerifiedBuild`) VALUES
(4461, 97000001, 1, 11, 'Yes. I would like to unlearn my legacy talents.', 0, 0, 0, 0, 0, 0, 100000, 'Do you want to unlearn all of your legacy perks?', 0, 0);
