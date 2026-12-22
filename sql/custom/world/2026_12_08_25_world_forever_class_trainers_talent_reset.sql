-- Class trainers with no "I wish to unlearn my talents." (oniduka, Discord 12-08). A read-only check on dev (talentreset-1208)
-- listed 50 trainers without it (198 have it). Pet trainers (menu 4783) and mage portal trainers are left alone: they never reset
-- talents. The real class trainers below have sniffed or retail menus that hold only the training option (the reset option has
-- conditions, class + level 10, so a sniff by a character who did not meet them never sees it), same as the dwarf shaman
-- (2026_12_01_57) and undead paladin (2026_12_03_90) trainers. Each menu gets the option as every other class trainer here:
-- OptionNpc 11 TalentMaster, confirm menu 4461, BroadcastText 8261, that class and level 10+; and the 1.60 dual spec purchase
-- (50 gold, GossipOptionID 95000000 + menu, Player::IsClassicDualSpecGossipOption) where the menu has none yet.
-- OptionID 30 / 31 put them after the menu's own options. Safe to run again.
-- 41126 Warrior: Blademaster Ren 251964, Seena Skybreaker 252377, Corsan Earthrazer 254088
-- 39691 Paladin: Hilda the Breaker 246389
-- 41123 Hunter: Tai'ree Farsight 251376, Elayaa Easewind 254084
-- 4659 Rogue: Jorik Kerridan 915
-- 4676 Rogue: Solm Hargrin 916
-- 381 Rogue: Keryn Sylvius 917
-- 410 Rogue: Hogral Bakkan 1234
-- 85 Rogue: David Trias 2122, Marion Call 2130
-- 141 Rogue: Rwag 3155, Kaplak 3170
-- 4690 Rogue: Frahun Shadewhisper 3594
-- 436 Rogue: Jannok Breezesong 3599
-- 41124 Rogue: Akeri Duskblade 251389, Eltheen Nightbreeze 252379, Miriaan Mistblade 254087
-- 41125 Shaman: Windshaper Boro 251374, Aarnor Galestrike 254082
-- 2998011 Shaman: Sessaria Skystride 252382
-- 41122 Mage: Dorii Brightwhisper 251379, Anathamaas Aetherwind 252373, Shenaan Spellwind 254086
-- 4687 Druid: Loganaar 12042
-- 41121 Druid: Xyton Silverwind 251373
-- 43828 Druid: Lotheluum Starbreeze 252359
DELETE FROM `gossip_menu_option` WHERE `GossipOptionID` IN (941126010,939691010,941123010,904659010,904676010,900381010,900410010,900085010,900141010,904690010,900436010,941124010,941125010,299801101,941122010,904687010,941121010,943828010,95041126,95039691,95041123,95004659,95004676,95000381,95000410,95000085,95000141,95004690,95000436,95041124,95041125,95998011,95041122,95004687,95041121,95043828)
    OR (`MenuID` IN (41126,39691,41123,4659,4676,381,410,85,141,4690,436,41124,41125,2998011,41122,4687,41121,43828) AND `OptionID` IN (30, 31));
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(41126,941126010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(39691,939691010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(41123,941123010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(4659,904659010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(4676,904676010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(381,900381010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(410,900410010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(85,900085010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(141,900141010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(4690,904690010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(436,900436010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(41124,941124010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(41125,941125010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(2998011,299801101,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(41122,941122010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(4687,904687010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(41121,941121010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(43828,943828010,30,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41126,95041126,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41126 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 39691,95039691,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 39691 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41123,95041123,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41123 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 4659,95004659,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 4659 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 4676,95004676,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 4676 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 381,95000381,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 381 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 410,95000410,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 410 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 85,95000085,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 85 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 141,95000141,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 141 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 4690,95004690,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 4690 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 436,95000436,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 436 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41124,95041124,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41124 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41125,95041125,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41125 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 2998011,95998011,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 2998011 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41122,95041122,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41122 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 4687,95004687,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 4687 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 41121,95041121,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 41121 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 43828,95043828,31,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu_option` WHERE `MenuID` = 43828 AND `GossipOptionID` BETWEEN 95000000 AND 95999999);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (41126,39691,41123,4659,4676,381,410,85,141,4690,436,41124,41125,2998011,41122,4687,41121,43828) AND `SourceEntry` = 30;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,41126,30,0,0,15,0,1,0,0,0,0,0,'','Warrior trainer menu 41126: unlearn talents only for warriors'),
(15,41126,30,0,0,27,0,10,3,0,0,0,0,'','Warrior trainer menu 41126: unlearn talents from level 10'),
(15,39691,30,0,0,15,0,2,0,0,0,0,0,'','Paladin trainer menu 39691: unlearn talents only for paladins'),
(15,39691,30,0,0,27,0,10,3,0,0,0,0,'','Paladin trainer menu 39691: unlearn talents from level 10'),
(15,41123,30,0,0,15,0,4,0,0,0,0,0,'','Hunter trainer menu 41123: unlearn talents only for hunters'),
(15,41123,30,0,0,27,0,10,3,0,0,0,0,'','Hunter trainer menu 41123: unlearn talents from level 10'),
(15,4659,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 4659: unlearn talents only for rogues'),
(15,4659,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 4659: unlearn talents from level 10'),
(15,4676,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 4676: unlearn talents only for rogues'),
(15,4676,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 4676: unlearn talents from level 10'),
(15,381,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 381: unlearn talents only for rogues'),
(15,381,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 381: unlearn talents from level 10'),
(15,410,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 410: unlearn talents only for rogues'),
(15,410,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 410: unlearn talents from level 10'),
(15,85,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 85: unlearn talents only for rogues'),
(15,85,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 85: unlearn talents from level 10'),
(15,141,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 141: unlearn talents only for rogues'),
(15,141,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 141: unlearn talents from level 10'),
(15,4690,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 4690: unlearn talents only for rogues'),
(15,4690,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 4690: unlearn talents from level 10'),
(15,436,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 436: unlearn talents only for rogues'),
(15,436,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 436: unlearn talents from level 10'),
(15,41124,30,0,0,15,0,8,0,0,0,0,0,'','Rogue trainer menu 41124: unlearn talents only for rogues'),
(15,41124,30,0,0,27,0,10,3,0,0,0,0,'','Rogue trainer menu 41124: unlearn talents from level 10'),
(15,41125,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 41125: unlearn talents only for shamans'),
(15,41125,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 41125: unlearn talents from level 10'),
(15,2998011,30,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 2998011: unlearn talents only for shamans'),
(15,2998011,30,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 2998011: unlearn talents from level 10'),
(15,41122,30,0,0,15,0,128,0,0,0,0,0,'','Mage trainer menu 41122: unlearn talents only for mages'),
(15,41122,30,0,0,27,0,10,3,0,0,0,0,'','Mage trainer menu 41122: unlearn talents from level 10'),
(15,4687,30,0,0,15,0,1024,0,0,0,0,0,'','Druid trainer menu 4687: unlearn talents only for druids'),
(15,4687,30,0,0,27,0,10,3,0,0,0,0,'','Druid trainer menu 4687: unlearn talents from level 10'),
(15,41121,30,0,0,15,0,1024,0,0,0,0,0,'','Druid trainer menu 41121: unlearn talents only for druids'),
(15,41121,30,0,0,27,0,10,3,0,0,0,0,'','Druid trainer menu 41121: unlearn talents from level 10'),
(15,43828,30,0,0,15,0,1024,0,0,0,0,0,'','Druid trainer menu 43828: unlearn talents only for druids'),
(15,43828,30,0,0,27,0,10,3,0,0,0,0,'','Druid trainer menu 43828: unlearn talents from level 10');
