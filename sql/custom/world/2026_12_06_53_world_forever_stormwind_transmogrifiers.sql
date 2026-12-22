-- The Stormwind transmogrifier opens an empty window (Discord bug-reports EN and RU, 2026-12-06). Fyrenz Vishonar 270581 and Mon'ye
-- 270582 got a greeting-only gossip menu in 0.1.41 (2998112, 2998113 from the Everlake gossip text part of 2026_11_29_50), with no
-- option in it, so talking to them shows the greeting and nothing to click. The live sniff of the third Forever transmogrifier,
-- Spellweaver Thaldris 270513 (2026_12_04_30), has the same greeting (BroadcastText 321055) in menu 44189 with the "I want to
-- transmogrify my gear." option (icon 34). The two now use that menu. Safe to run again.
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (270581, 270582);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(270581,44189,0),
(270582,44189,0);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (2998112, 2998113);
DELETE FROM `npc_text` WHERE `ID` IN (2998112, 2998113);
