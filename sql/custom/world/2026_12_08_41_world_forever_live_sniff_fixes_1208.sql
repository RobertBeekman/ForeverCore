-- WoW Forever: NPC factions and one home spot from Karrz's live captures of 7 and 8 December 2026 (client 1.60.1.71309).
-- Every value below is what the live server sent in the creature's update fields, the same on every sighting.
-- Bolder'ok ogres (Riverglades): live faction templates 3608/3609/3611 belong to the ogre faction 2782, friendly to the Horde
-- and hostile to the Alliance. Gobam and Hamur only give Horde quests (94734, 94737, 95183, 96026), so this matches.
-- Chub'chob's ring fight summon still turns hostile through its SmartAI; that row is left alone.
-- Left out on purpose: escort NPCs (Corporal Keeshan, Dunston Willis, Jom-jom), whose live faction is the escort one.
-- Safe to run again.

UPDATE `creature_template` SET `faction`=68 WHERE `entry`=13155; -- Deathstalker Agent (was 1214)
UPDATE `creature_template` SET `faction`=3608 WHERE `entry`=255849; -- Bolder'ok Magus (was 45)
UPDATE `creature_template` SET `faction`=14 WHERE `entry`=255892; -- Bonegnaw (was 16)
UPDATE `creature_template` SET `faction`=18 WHERE `entry`=255898; -- Murloc Oracle (was 14)
UPDATE `creature_template` SET `faction`=18 WHERE `entry`=255899; -- Murloc Tideskimmer (was 14)
UPDATE `creature_template` SET `faction`=18 WHERE `entry`=256801; -- Murloc Warrior (was 14)
UPDATE `creature_template` SET `faction`=3608 WHERE `entry`=257055; -- Clobrok (was 7)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=257057; -- Glop (was 35)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=257058; -- Gobam (was 7)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=257059; -- Chub'chob (was 35)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=263230; -- Dorb (was 35)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry`=263440; -- Hamur (was 7)
UPDATE `creature_template` SET `faction`=3611 WHERE `entry`=263749; -- Gronok the Butcher (was 35)
UPDATE `creature_template` SET `faction`=474 WHERE `entry`=257062; -- Jezap Jinglesprocket (was 35)
UPDATE `creature_template` SET `faction`=189 WHERE `entry`=258617; -- Snort (was 16)
UPDATE `creature_template` SET `faction`=189 WHERE `entry`=266862; -- Juvenile Paletusk (was 16)
UPDATE `creature_template` SET `faction`=778 WHERE `entry`=259758; -- Gul'gash (was 16)
UPDATE `creature_template` SET `faction`=16 WHERE `entry`=260244; -- Monstrous Threshadon (was 14)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=260390; -- Captain Bentcoin (was 35)
UPDATE `creature_template` SET `faction`=190 WHERE `entry`=260391; -- Captain Haynes (was 35)
UPDATE `creature_template` SET `faction`=694 WHERE `entry`=270637; -- Howin Kindfeather (was 35)
UPDATE `creature_template` SET `faction`=694 WHERE `entry`=271012; -- Bassbeak (was 35)
UPDATE `creature_template` SET `faction`=54 WHERE `entry`=1380; -- Saean (was 57)
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=257429; -- Furious Shadowforge Digger (was 73)
UPDATE `creature_template` SET `faction`=23 WHERE `entry`=258785; -- High Priestess Mims (was 55)
UPDATE `creature_template` SET `faction`=55 WHERE `entry`=269577; -- Dorgaron (was 35)
UPDATE `creature_template` SET `faction`=14 WHERE `entry`=269756; -- Malevolent Mirage (was 35)
UPDATE `creature_template` SET `faction`=80 WHERE `entry`=273437; -- Turlethion Moonrage (was 16)
UPDATE `creature_template` SET `faction`=14 WHERE `entry`=276009; -- Avala (was 37)

-- Dunston Willis (259057): live home spot. Seen standing here at 09:39 and again on his respawn at 09:49 after an escort
-- (same point both times). Ours stood about 230 yd away at -7087.5 -5116.9, a Wowhead sighting average.
UPDATE `creature` SET `position_x`=-6872.184,`position_y`=-5225.349,`position_z`=91.298,`orientation`=2.4788 WHERE `guid`=47600490 AND `id`=259057;
