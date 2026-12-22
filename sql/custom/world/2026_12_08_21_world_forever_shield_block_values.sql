-- Block value of the WoW Forever shields (Discord 12-08, dumpins: Unearthed Barrier, Bonepile Gaze, Irradiated Shield, Mirror of
-- Rath'mael and Repurposed Rack show no block). Player::GetClassicShieldBlockValue reads item_classic_block, which 2026_10_04_04 filled
-- from VMaNGOS, so none of the 59 shields added after vanilla had a row: their base block was 0 and only strength / 20 counted.
-- Values are the live block from each item's Wowhead Forever tooltip (nether.wowhead.com/forever/tooltip/item/ID, 8 Dec 2026).
-- Safe to run again.
DELETE FROM `item_classic_block` WHERE `entry` IN (234562,234588,235473,235474,241086,246265,257135,257255,257336,259460,260210,263305,263431,270065,270270,271213,271798,272591,272838,273055,273811,274043,274290,274418,274460,274652,275049,275051,275290,275649,275864,276204,276334,276456,276754,276879,276889,277257,277258,277555,278468,278469,279262,279831,280014,280063,280696,281020,281307,281637,281650,281731,282555,284066,284322,285344,286140,286740,286982);
INSERT INTO `item_classic_block` (`entry`, `block`) VALUES
(234562,56), -- High Warlord's Shield Wall
(234588,56), -- Grand Marshal's Aegis
(235473,56), -- Grand Marshal's Barricade
(235474,56), -- High Warlord's Barricade
(241086,1), -- Scarlet Tower Shield
(246265,5), -- Salvaged Wooden Tower Shield
(257135,1), -- Huntress' Kite Shield
(257255,3), -- Highlands Defender's Shield
(257336,3), -- Peacekeeper's Buckler
(259460,1), -- Shield, Lordaeron Guard
(260210,35), -- A Bigger Shield
(263305,4), -- Windshaped Shield
(263431,4), -- Defender's Aegis
(270065,15), -- Farseer's Forgotten Shield
(270270,15), -- Scale of the Tidebender
(271213,11), -- Mirror of Rath'mael
(271798,15), -- Desperate Barrier
(272591,44), -- Premier High Warlord's Shield Wall
(272838,44), -- Premier Grand Marshal's Aegis
(273055,15), -- Bonepile Gaze
(273811,14), -- Repurposed Rack
(274043,16), -- Irradiated Shield
(274290,16), -- Painwalker Buckler
(274418,36), -- Burrow Barricade
(274460,1), -- Monster - Shield, Night Elf Huntress
(274652,27), -- Wall of Water
(275049,21), -- Farholde Bastion
(275051,21), -- Twilight Barrier
(275290,5), -- Stormforged Protector
(275649,33), -- Bramblebark Barrier
(275864,29), -- Putridus Wall
(276204,24), -- Thrash's Trash
(276334,31), -- Hand-Hewn Buckler
(276456,38), -- Plague Defiled Buckler
(276754,34), -- Sunderbark Vigil
(276879,35), -- Backroom Bulwark
(276889,9), -- Thornwoven Shield
(277257,13), -- Raven Hill Crest
(277258,24), -- Crest of Elucidation
(277555,3), -- Monster - Shield, Skyborne (Gray)
(278468,44), -- Premier Grand Marshal's Barricade
(278469,44), -- Premier High Warlord's Barricade
(279262,44), -- Evergreen Shield
(279831,34), -- Fatebound Buckler
(280014,40), -- Raptorscale Bulwark
(280063,38), -- Bloodfur Bulwark
(280696,20), -- Elementalist's Guard
(281020,3), -- Monster - Shield, Skyborne (White)
(281307,12), -- Dragonmaw Buckler
(281637,36), -- Antique Bulwark
(281650,23), -- Dragonscale Buckler
(281731,1), -- Restored Buckler
(282555,18), -- Shadowforge Shield
(284066,37), -- Husk of the Husk
(284322,4), -- Invading Marine's Shield
(285344,13), -- Guard Captain's Barrier
(286140,1), -- Monster - Shield, Paladin
(286740,3), -- Proud Brave's Guard
(286982,15); -- Unearthed Barrier
