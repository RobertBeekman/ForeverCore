-- WoW Forever raid weapons: chance-on-hit rates measured from live 71346 raid logs by wowsims/forever (MIT, commit aef130751,
-- tools/database/overrides/weapon_procs.go; only the rates are taken). These weapons' proc spells carry no chance and no
-- per-minute record in the 1.60 client data, so without a row the server used the weapon speed rate.
--  Abysswalker Greathammer 280206 (Light in the Dark 1307940): 1.5 a minute
--  Wyr'raendor, the Rotcleaver 278217 (Rotcleaver 1306622): 2 a minute
--  Yjn'raathma, Sword of the Still Wind 278224 (1306933): 2.05 a minute
--  Secare'alas, Edge of Shattering Skies 278461 (Skyshatter 1307696): 3.1 a minute
--  Hexcalibur 278661 (1308843): 1.95 a minute
-- Safe to run again.
INSERT INTO `item_template_addon` (`Id`,`SpellPPMChance`) VALUES
(280206,1.5),
(278217,2),
(278224,2.05),
(278461,3.1),
(278661,1.95)
ON DUPLICATE KEY UPDATE `SpellPPMChance` = VALUES(`SpellPPMChance`);
