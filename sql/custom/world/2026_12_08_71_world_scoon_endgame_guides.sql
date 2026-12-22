-- scoon's endgame guides (his own: quest ids and short titles), GPL-2.0-or-later like his other contributions.
-- Needs 2026_12_08_70 (the scoon_guide tables) first.
-- Scoon endgame guides (Polestar format): raid attunements for level 60 self-bots. Each step names only its quest; the server finds
-- the quest giver / turn-in npc or object in the quest tables and its spot from that npc's spawn. Quests missing on this server are skipped.
-- Dungeon and raid objectives are yours to do: the guide walks you to the givers and waits up to 35 min per goal.
DELETE FROM scoon_guide WHERE guide LIKE 'scoon/endgame/%';
DELETE FROM scoon_guide_step WHERE guide LIKE 'scoon/endgame/%';
INSERT INTO scoon_guide (guide, title, faction, races, min_level, max_level, next_guides, faction_levels) VALUES
('scoon/endgame/01-molten-core','Molten Core attunement',0,'',60,60,'scoon/endgame/02-onyxia-horde,scoon/endgame/02-onyxia-alliance','{}'),
('scoon/endgame/02-onyxia-horde','Onyxia attunement (Horde)',2,'',60,60,'scoon/endgame/03-blackwing-lair','{}'),
('scoon/endgame/02-onyxia-alliance','Onyxia attunement (Alliance)',1,'',60,60,'scoon/endgame/03-blackwing-lair','{}'),
('scoon/endgame/03-blackwing-lair','Blackwing Lair attunement',0,'',60,60,'','{}');
INSERT INTO scoon_guide_step (guide, step, title, data) VALUES
('scoon/endgame/01-molten-core',0,'Attunement to the Core (Lothos Riftwaker, Blackrock Mountain): the Core Fragment is in Blackrock Depths','{"goals":[{"t":"accept","quest":7848},{"t":"turnin","quest":7848}]}'),
('scoon/endgame/02-onyxia-horde',0,'Warlord''s Command (item from Lower Blackrock Spire)','{"goals":[{"t":"accept","quest":4903},{"t":"turnin","quest":4903}]}'),
('scoon/endgame/02-onyxia-horde',1,'Eitrigg''s Wisdom','{"goals":[{"t":"accept","quest":4941},{"t":"turnin","quest":4941}]}'),
('scoon/endgame/02-onyxia-horde',2,'For The Horde!','{"goals":[{"t":"accept","quest":4974},{"t":"turnin","quest":4974}]}'),
('scoon/endgame/02-onyxia-horde',3,'What the Wind Carries','{"goals":[{"t":"accept","quest":6566},{"t":"turnin","quest":6566}]}'),
('scoon/endgame/02-onyxia-horde',4,'The Champion of the Horde','{"goals":[{"t":"accept","quest":6567},{"t":"turnin","quest":6567}]}'),
('scoon/endgame/02-onyxia-horde',5,'The Testament of Rexxar','{"goals":[{"t":"accept","quest":6568},{"t":"turnin","quest":6568}]}'),
('scoon/endgame/02-onyxia-horde',6,'Oculus Illusions','{"goals":[{"t":"accept","quest":6569},{"t":"turnin","quest":6569}]}'),
('scoon/endgame/02-onyxia-horde',7,'Emberstrife','{"goals":[{"t":"accept","quest":6570},{"t":"turnin","quest":6570}]}'),
('scoon/endgame/02-onyxia-horde',8,'The Test of Skulls, Scryer','{"goals":[{"t":"accept","quest":6582},{"t":"turnin","quest":6582}]}'),
('scoon/endgame/02-onyxia-horde',9,'The Test of Skulls, Somnus','{"goals":[{"t":"accept","quest":6583},{"t":"turnin","quest":6583}]}'),
('scoon/endgame/02-onyxia-horde',10,'The Test of Skulls, Chronalis','{"goals":[{"t":"accept","quest":6584},{"t":"turnin","quest":6584}]}'),
('scoon/endgame/02-onyxia-horde',11,'The Test of Skulls, Axtroz','{"goals":[{"t":"accept","quest":6585},{"t":"turnin","quest":6585}]}'),
('scoon/endgame/02-onyxia-horde',12,'Ascension','{"goals":[{"t":"accept","quest":6601},{"t":"turnin","quest":6601}]}'),
('scoon/endgame/02-onyxia-horde',13,'Blood of the Black Dragon Champion','{"goals":[{"t":"accept","quest":6602},{"t":"turnin","quest":6602}]}'),
('scoon/endgame/02-onyxia-alliance',0,'Dragonkin Menace','{"goals":[{"t":"accept","quest":4182},{"t":"turnin","quest":4182}]}'),
('scoon/endgame/02-onyxia-alliance',1,'The True Masters','{"goals":[{"t":"accept","quest":4183},{"t":"turnin","quest":4183}]}'),
('scoon/endgame/02-onyxia-alliance',2,'The True Masters','{"goals":[{"t":"accept","quest":4184},{"t":"turnin","quest":4184}]}'),
('scoon/endgame/02-onyxia-alliance',3,'The True Masters','{"goals":[{"t":"accept","quest":4185},{"t":"turnin","quest":4185}]}'),
('scoon/endgame/02-onyxia-alliance',4,'The True Masters','{"goals":[{"t":"accept","quest":4186},{"t":"turnin","quest":4186}]}'),
('scoon/endgame/02-onyxia-alliance',5,'The True Masters','{"goals":[{"t":"accept","quest":4223},{"t":"turnin","quest":4223}]}'),
('scoon/endgame/02-onyxia-alliance',6,'The True Masters','{"goals":[{"t":"accept","quest":4224},{"t":"turnin","quest":4224}]}'),
('scoon/endgame/02-onyxia-alliance',7,'Marshal Windsor','{"goals":[{"t":"accept","quest":4241},{"t":"turnin","quest":4241}]}'),
('scoon/endgame/02-onyxia-alliance',8,'Abandoned Hope','{"goals":[{"t":"accept","quest":4242},{"t":"turnin","quest":4242}]}'),
('scoon/endgame/02-onyxia-alliance',9,'A Crumpled Up Note','{"goals":[{"t":"accept","quest":4264},{"t":"turnin","quest":4264}]}'),
('scoon/endgame/02-onyxia-alliance',10,'A Shred of Hope','{"goals":[{"t":"accept","quest":4282},{"t":"turnin","quest":4282}]}'),
('scoon/endgame/02-onyxia-alliance',11,'Jail Break!','{"goals":[{"t":"accept","quest":4322},{"t":"turnin","quest":4322}]}'),
('scoon/endgame/02-onyxia-alliance',12,'Stormwind Rendezvous','{"goals":[{"t":"accept","quest":6402},{"t":"turnin","quest":6402}]}'),
('scoon/endgame/02-onyxia-alliance',13,'The Great Masquerade','{"goals":[{"t":"accept","quest":6403},{"t":"turnin","quest":6403}]}'),
('scoon/endgame/02-onyxia-alliance',14,'The Dragon''s Eye','{"goals":[{"t":"accept","quest":6501},{"t":"turnin","quest":6501}]}'),
('scoon/endgame/02-onyxia-alliance',15,'Drakefire Amulet','{"goals":[{"t":"accept","quest":6502},{"t":"turnin","quest":6502}]}'),
('scoon/endgame/03-blackwing-lair',0,'Blackhand''s Command (item from Upper Blackrock Spire''s Scarshield Quartermaster; touch the Orb of Command)','{"goals":[{"t":"accept","quest":7761},{"t":"turnin","quest":7761}]}');
-- The last levelling guides lead on to the endgame chain.
UPDATE scoon_guide SET next_guides='scoon/endgame/01-molten-core' WHERE guide IN ('forever/horde/50-60/07-felwood','forever/alliance/50-60/06-silithus') AND (next_guides IS NULL OR next_guides='');
