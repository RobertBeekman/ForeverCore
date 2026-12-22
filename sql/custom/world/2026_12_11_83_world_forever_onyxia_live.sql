-- Onyxia (10184) as on WoW Forever live, loot part (the 12 min enrage is in classic_boss_onyxia.cpp).
-- Source: method.gg "All WoW Forever Phase 1 Raid Loot" Onyxia's Lair table + mmonerds/wowhead Forever guides (11 Dec, facts
-- only). Live drops the three Corrupted Helm tier tokens (Warden 279031: hunter/mage/druid, Sentinel 279032: paladin/rogue/
-- priest, Harbinger 279033: warrior/shaman/warlock) INSTEAD of the classic tier 2 helms, plus new items.
--  * Tier 2 helm references 30000 / 30261 come off Onyxia (the references stay for anyone else using them).
--  * One Corrupted Helm each kill, equal chance (INFERRED, like the Hyjal tokens).
--  * New live items as list 48181818, 1 per kill (count INFERRED): Sash of the Broodmother 278548, Bracers of Royal Authority
--    278549, Regent's Veil 278550, Matron's Call 278551, Grips of Influence 278552, Black Court Bindings 279047, Deceit 228162,
--    Dragonslayer's Javelin 228165, Key to the Kingdom 228166, Tome of Frost Ward V 22890, Grimoire of Shadow Ward IV 22891.
--  * Everything else she drops (heads, hide backpack, scales, sinew, her classic epics) stays as it was.
-- Not changed: her health. No live number exists (players say "about 6 million", Wowhead shows the classic 1,099,230 she
-- already has). Safe to run again.
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 1 AND `Item` IN (30000,30261);
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 0 AND `Item` IN (279031,279032,279033);
DELETE FROM `creature_loot_template` WHERE `Entry` = 10184 AND `ItemType` = 1 AND `Item` = 48181818;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(10184,0,279031,0,0,1,9,1,1,'Onyxia: Corrupted Helm of the Warden, one helm token each kill (equal chance INFERRED)'),
(10184,0,279032,0,0,1,9,1,1,'Onyxia: Corrupted Helm of the Sentinel, one helm token each kill (equal chance INFERRED)'),
(10184,0,279033,0,0,1,9,1,1,'Onyxia: Corrupted Helm of the Harbinger, one helm token each kill (equal chance INFERRED)'),
(10184,1,48181818,100,0,1,0,1,1,'Onyxia: 1 item from the WoW Forever list each kill (count INFERRED)');
DELETE FROM `reference_loot_template` WHERE `Entry` = 48181818;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(48181818,0,278548,0,0,1,1,1,1,'Onyxia: Sash of the Broodmother'),
(48181818,0,278549,0,0,1,1,1,1,'Onyxia: Bracers of Royal Authority'),
(48181818,0,278550,0,0,1,1,1,1,'Onyxia: Regent''s Veil'),
(48181818,0,278551,0,0,1,1,1,1,'Onyxia: Matron''s Call'),
(48181818,0,278552,0,0,1,1,1,1,'Onyxia: Grips of Influence'),
(48181818,0,279047,0,0,1,1,1,1,'Onyxia: Black Court Bindings'),
(48181818,0,228162,0,0,1,1,1,1,'Onyxia: Deceit'),
(48181818,0,228165,0,0,1,1,1,1,'Onyxia: Dragonslayer''s Javelin'),
(48181818,0,228166,0,0,1,1,1,1,'Onyxia: Key to the Kingdom'),
(48181818,0,22890,0,0,1,1,1,1,'Onyxia: Tome of Frost Ward V'),
(48181818,0,22891,0,0,1,1,1,1,'Onyxia: Grimoire of Shadow Ward IV');
