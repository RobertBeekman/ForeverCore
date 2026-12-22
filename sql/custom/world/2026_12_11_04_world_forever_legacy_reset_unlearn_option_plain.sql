-- Classic 1.60 class trainers' "I wish to unlearn my class or legacy talents." (2026_12_11_03): ObjectMgr::LoadGossipMenuItems
-- drops ActionMenuID on any option that is not OptionNpc 0, so with OptionNpc 11 it reset the talents at once and the unlearn
-- window (4461) never opened. It is a plain option that opens 4461; Player::PrepareGossipMenu shows it only to whom the trainer can
-- reset talents (its class, level 10+). Safe to run again.
UPDATE `gossip_menu_option` SET `OptionNpc` = 0 WHERE `ActionMenuID` = 4461 AND `MenuID` <> 4461 AND `OptionNpc` <> 0;
