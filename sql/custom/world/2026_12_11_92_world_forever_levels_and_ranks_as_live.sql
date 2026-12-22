-- Spawn check against live WoW Forever, part 3: creature levels and ranks that differ from live.
-- Live = EG Link (CC BY 4.0): levels players saw on the creature (tooltips, kills, combat log) on every Forever build up to
-- 71346, and the rank (classification) in the live client creature cache. Only creatures we spawn, and only where every
-- live level is outside ours (one level of slack). Level 1 rows were placeholders from imports (e.g. Kala'th, Red Drake,
-- Brerufa: live 60). Each row changes only while it still holds our old value. Safe to run again.
-- Levels: 73 creatures. Ranks: 17 creatures (0 normal, 1 elite, 2 rare elite, 3 boss, 4 rare).
UPDATE `creature_classic_level` SET `level_min`=11, `level_max`=12 WHERE `entry`=260432 AND `level_min`=8 AND `level_max`=8; -- Shadowvale Mystic
UPDATE `creature_classic_level` SET `level_min`=55, `level_max`=55 WHERE `entry`=275164 AND `level_min`=30 AND `level_max`=30; -- Arcane Sentry
UPDATE `creature_classic_level` SET `level_min`=47, `level_max`=50 WHERE `entry`=4374 AND `level_min`=59 AND `level_max`=61; -- Strashaz Hydra
UPDATE `creature_classic_level` SET `level_min`=24, `level_max`=24 WHERE `entry`=4275 AND `level_min`=26 AND `level_max`=26; -- Archmage Arugal
UPDATE `creature_classic_level` SET `level_min`=33, `level_max`=33 WHERE `entry`=2414 AND `level_min`=35 AND `level_max`=35; -- Kegan Darkmar
UPDATE `creature_classic_level` SET `level_min`=33, `level_max`=33 WHERE `entry`=2415 AND `level_min`=36 AND `level_max`=36; -- Warden Belamoore
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=42 WHERE `entry`=5601 AND `level_min`=37 AND `level_max`=37; -- Khan Jehn
UPDATE `creature_classic_level` SET `level_min`=7, `level_max`=7 WHERE `entry`=471 AND `level_min`=10 AND `level_max`=10; -- Mother Fang
UPDATE `creature_classic_level` SET `level_min`=30, `level_max`=30 WHERE `entry`=6168 AND `level_min`=28 AND `level_max`=28; -- Roogug
UPDATE `creature_classic_level` SET `level_min`=58, `level_max`=59 WHERE `entry`=11258 AND `level_min`=1 AND `level_max`=1; -- Frail Skeleton
UPDATE `creature_classic_level` SET `level_min`=56, `level_max`=56 WHERE `entry`=10698 AND `level_min`=53 AND `level_max`=54; -- Summoned Zombie
UPDATE `creature_classic_level` SET `level_min`=24, `level_max`=24 WHERE `entry`=10000 AND `level_min`=26 AND `level_max`=26; -- Arugal
UPDATE `creature_classic_level` SET `level_min`=50, `level_max`=50 WHERE `entry`=247473 AND `level_min`=47 AND `level_max`=47; -- Izvi Gildfizz
UPDATE `creature_classic_level` SET `level_min`=5, `level_max`=5 WHERE `entry`=252155 AND `level_min`=10 AND `level_max`=10; -- Peacekeeper Vaaniel
UPDATE `creature_classic_level` SET `level_min`=45, `level_max`=45 WHERE `entry`=253066 AND `level_min`=36 AND `level_max`=36; -- Umarak
UPDATE `creature_classic_level` SET `level_min`=40, `level_max`=40 WHERE `entry`=253139 AND `level_min`=34 AND `level_max`=34; -- Gorhak
UPDATE `creature_classic_level` SET `level_min`=40, `level_max`=40 WHERE `entry`=253140 AND `level_min`=34 AND `level_max`=34; -- Molkar
UPDATE `creature_classic_level` SET `level_min`=37, `level_max`=37 WHERE `entry`=253163 AND `level_min`=35 AND `level_max`=35; -- Grolkar
UPDATE `creature_classic_level` SET `level_min`=45, `level_max`=45 WHERE `entry`=253177 AND `level_min`=38 AND `level_max`=38; -- Nerlokh
UPDATE `creature_classic_level` SET `level_min`=39, `level_max`=42 WHERE `entry`=253431 AND `level_min`=1 AND `level_max`=1; -- Gelkis Captive
UPDATE `creature_classic_level` SET `level_min`=45, `level_max`=45 WHERE `entry`=253851 AND `level_min`=1 AND `level_max`=1; -- Hagiak
UPDATE `creature_classic_level` SET `level_min`=40, `level_max`=41 WHERE `entry`=255238 AND `level_min`=43 AND `level_max`=43; -- Magram Outrunner
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=255693 AND `level_min`=1 AND `level_max`=1; -- Kala''th
UPDATE `creature_classic_level` SET `level_min`=35, `level_max`=36 WHERE `entry`=255774 AND `level_min`=38 AND `level_max`=38; -- Redridge Scout
UPDATE `creature_classic_level` SET `level_min`=6, `level_max`=6 WHERE `entry`=255887 AND `level_min`=9 AND `level_max`=9; -- Slydris
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=43 WHERE `entry`=256795 AND `level_min`=46 AND `level_max`=46; -- Twilight Fanatic
UPDATE `creature_classic_level` SET `level_min`=39, `level_max`=40 WHERE `entry`=256807 AND `level_min`=42 AND `level_max`=42; -- Shore Crawler
UPDATE `creature_classic_level` SET `level_min`=57, `level_max`=58 WHERE `entry`=256809 AND `level_min`=60 AND `level_max`=60; -- Predatory Hyjal Stag
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=256978 AND `level_min`=1 AND `level_max`=1; -- Brerufa
UPDATE `creature_classic_level` SET `level_min`=43, `level_max`=43 WHERE `entry`=257057 AND `level_min`=41 AND `level_max`=41; -- Glop
UPDATE `creature_classic_level` SET `level_min`=45, `level_max`=45 WHERE `entry`=257059 AND `level_min`=43 AND `level_max`=43; -- Chub''chob
UPDATE `creature_classic_level` SET `level_min`=36, `level_max`=36 WHERE `entry`=257281 AND `level_min`=39 AND `level_max`=39; -- Sos''mol
UPDATE `creature_classic_level` SET `level_min`=36, `level_max`=36 WHERE `entry`=257304 AND `level_min`=31 AND `level_max`=31; -- Alyce
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=257315 AND `level_min`=24 AND `level_max`=24; -- Ash''alari
UPDATE `creature_classic_level` SET `level_min`=19, `level_max`=19 WHERE `entry`=257316 AND `level_min`=22 AND `level_max`=22; -- Cowardly Peon
UPDATE `creature_classic_level` SET `level_min`=30, `level_max`=30 WHERE `entry`=258317 AND `level_min`=37 AND `level_max`=37; -- Benjy Wheeler
UPDATE `creature_classic_level` SET `level_min`=35, `level_max`=35 WHERE `entry`=258697 AND `level_min`=38 AND `level_max`=38; -- Farmer Elbrim
UPDATE `creature_classic_level` SET `level_min`=36, `level_max`=36 WHERE `entry`=258935 AND `level_min`=1 AND `level_max`=1; -- Curly
UPDATE `creature_classic_level` SET `level_min`=36, `level_max`=36 WHERE `entry`=258963 AND `level_min`=39 AND `level_max`=39; -- Hurley
UPDATE `creature_classic_level` SET `level_min`=5, `level_max`=5 WHERE `entry`=259049 AND `level_min`=36 AND `level_max`=36; -- Robbie Holmsby
UPDATE `creature_classic_level` SET `level_min`=30, `level_max`=30 WHERE `entry`=259050 AND `level_min`=36 AND `level_max`=36; -- Eleanor Holmsby
UPDATE `creature_classic_level` SET `level_min`=37, `level_max`=37 WHERE `entry`=259254 AND `level_min`=39 AND `level_max`=39; -- Lost Horse
UPDATE `creature_classic_level` SET `level_min`=58, `level_max`=58 WHERE `entry`=259695 AND `level_min`=60 AND `level_max`=60; -- Renalard
UPDATE `creature_classic_level` SET `level_min`=36, `level_max`=36 WHERE `entry`=260026 AND `level_min`=38 AND `level_max`=38; -- Scout Bolain
UPDATE `creature_classic_level` SET `level_min`=40, `level_max`=40 WHERE `entry`=260048 AND `level_min`=38 AND `level_max`=38; -- Sentry Larsen
UPDATE `creature_classic_level` SET `level_min`=40, `level_max`=40 WHERE `entry`=260051 AND `level_min`=38 AND `level_max`=38; -- Sentry Fleming
UPDATE `creature_classic_level` SET `level_min`=45, `level_max`=45 WHERE `entry`=262284 AND `level_min`=43 AND `level_max`=43; -- Spek
UPDATE `creature_classic_level` SET `level_min`=62, `level_max`=62 WHERE `entry`=262306 AND `level_min`=43 AND `level_max`=43; -- Mukomonji
UPDATE `creature_classic_level` SET `level_min`=57, `level_max`=57 WHERE `entry`=263406 AND `level_min`=60 AND `level_max`=60; -- Elaena Moonwhisper
UPDATE `creature_classic_level` SET `level_min`=43, `level_max`=43 WHERE `entry`=263455 AND `level_min`=41 AND `level_max`=41; -- Bal''mog
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=42 WHERE `entry`=263613 AND `level_min`=39 AND `level_max`=39; -- Brother Lowley
UPDATE `creature_classic_level` SET `level_min`=56, `level_max`=56 WHERE `entry`=263757 AND `level_min`=1 AND `level_max`=1; -- Felflick
UPDATE `creature_classic_level` SET `level_min`=30, `level_max`=30 WHERE `entry`=264082 AND `level_min`=19 AND `level_max`=19; -- Broodmother Valraxx
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=265788 AND `level_min`=58 AND `level_max`=58; -- Kal''tinzan
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=265862 AND `level_min`=58 AND `level_max`=58; -- Enho Runehoof
UPDATE `creature_classic_level` SET `level_min`=56, `level_max`=56 WHERE `entry`=265866 AND `level_min`=58 AND `level_max`=58; -- Trigg Ironhand
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=265893 AND `level_min`=58 AND `level_max`=58; -- Dendarro
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=265895 AND `level_min`=58 AND `level_max`=58; -- Maruke
UPDATE `creature_classic_level` SET `level_min`=24, `level_max`=24 WHERE `entry`=266216 AND `level_min`=21 AND `level_max`=21; -- Lord Tomas
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=267097 AND `level_min`=1 AND `level_max`=1; -- Maerion Thaelemaches
UPDATE `creature_classic_level` SET `level_min`=57, `level_max`=58 WHERE `entry`=267125 AND `level_min`=60 AND `level_max`=60; -- Fleshflayer Ravener
UPDATE `creature_classic_level` SET `level_min`=34, `level_max`=34 WHERE `entry`=268705 AND `level_min`=55 AND `level_max`=55; -- Aka''rai
UPDATE `creature_classic_level` SET `level_min`=50, `level_max`=50 WHERE `entry`=270054 AND `level_min`=55 AND `level_max`=55; -- Tove Redstone
UPDATE `creature_classic_level` SET `level_min`=48, `level_max`=48 WHERE `entry`=270780 AND `level_min`=55 AND `level_max`=55; -- Qujo
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=271446 AND `level_min`=1 AND `level_max`=1; -- Red Drake
UPDATE `creature_classic_level` SET `level_min`=28, `level_max`=28 WHERE `entry`=271481 AND `level_min`=32 AND `level_max`=32; -- Captive Fire Elemental
UPDATE `creature_classic_level` SET `level_min`=55, `level_max`=55 WHERE `entry`=274944 AND `level_min`=57 AND `level_max`=57; -- Zeth Darkleaf
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=275174 AND `level_min`=62 AND `level_max`=62; -- Blackthorne Priest
UPDATE `creature_classic_level` SET `level_min`=35, `level_max`=35 WHERE `entry`=275980 AND `level_min`=38 AND `level_max`=38; -- Farholde Miner
UPDATE `creature_classic_level` SET `level_min`=60, `level_max`=60 WHERE `entry`=253471 AND `level_min`=1 AND `level_max`=1; -- Mordent Evenshade
UPDATE `creature_classic_level` SET `level_min`=55, `level_max`=55 WHERE `entry`=260383 AND `level_min`=52 AND `level_max`=52; -- Sergeant Ulka
UPDATE `creature_classic_level` SET `level_min`=42, `level_max`=42 WHERE `entry`=256418 AND `level_min`=39 AND `level_max`=39; -- Krom''rosh
UPDATE `creature_classic_level` SET `level_min`=5, `level_max`=5 WHERE `entry`=9256 AND `level_min`=1 AND `level_max`=1; -- Farm Chicken
UPDATE `creature_template` SET `Classification`=0 WHERE `entry`=262504 AND `Classification`=1; -- Earthen Ring Shaman
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=14304 AND `Classification`=0; -- Kor''kron Elite
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=3083 AND `Classification`=0; -- Honor Guard
UPDATE `creature_template` SET `Classification`=4 WHERE `entry`=3736 AND `Classification`=0; -- Darkslayer Mordenthal
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=9736 AND `Classification`=2; -- Quartermaster Zigris
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=3469 AND `Classification`=0; -- Ancient of War
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=9025 AND `Classification`=2; -- Lord Roccor
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=14454 AND `Classification`=1; -- The Windreaver
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=14464 AND `Classification`=1; -- Avalanchion
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=14461 AND `Classification`=1; -- Baron Charr
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=639 AND `Classification`=2; -- Edwin VanCleef
UPDATE `creature_template` SET `Classification`=1 WHERE `entry`=43 AND `Classification`=0; -- Mine Spider
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=7846 AND `Classification`=3; -- Teremus the Devourer
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=14457 AND `Classification`=1; -- Princess Tempestria
UPDATE `creature_template` SET `Classification`=0 WHERE `entry`=14242 AND `Classification`=1; -- Sulhasa
UPDATE `creature_template` SET `Classification`=0 WHERE `entry`=261998 AND `Classification`=1; -- Cenarion Hold Berserker
UPDATE `creature_template` SET `Classification`=2 WHERE `entry`=10819 AND `Classification`=4; -- Baron Bloodbane
