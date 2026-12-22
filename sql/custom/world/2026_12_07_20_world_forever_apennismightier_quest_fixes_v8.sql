-- Community quest fixes V8 by apennismightier (ForeverBots-QuestFixes_V8_12.05.26, tool version 2026-12-06-v8p, Discord bug forum
-- "Bulk Fixes for 1.41.2"; found, written and partly tested in game on his own 0.1.41 server by apennismightier). Taken as given, with his
-- credit: his blocks are copied unchanged (only the `world.` schema prefix is dropped, since our world database has its own name),
-- with his guards, guids (98760xxxx) and his VerifiedBuild mark 20261205, so his tool's Status and Undo see these rows as his.
-- Taken: 1 Lost Scout, 7 Scarab Shells, 8 Tabetha / Curator Thorius waypoint steps, 9 Wildkin Feathers, 10 Uldum Pedestal sides,
--        11 the 47 one-side object quests, 12 Repurposed Totems, 13 The Orphan chain, 14 fourteen no-XP monsters, 15 Rageroar,
--        16 Your Final Reward (Saria), 17 Satyrweed Brambles. His block 3 (sleeping bag cooldown) is in hotfixes 2026_12_07_20.
-- Not taken: 2 Rock Piles (dev has 8 since 2026_11_20_96, his 5 spots among them); 4 sleeping bag flag (dev's 2026_12_06_55 already
--        roots it and makes it passive and immune); 5 Jumbo Crawfish 50 % (a preference, he says so; 25 % is measured); 6 mana gem
--        hotfix (our core writes a gem's charge into its LegacySlotIndex slot, Item.cpp, so the client and server agree without it; his
--        report that the button is broken on 0.1.41 is checked on dev separately); the clean-up (only for servers that ran V2-V7).
-- Note on 10 and 11: 2026_12_01_50 gave quests live race masks from EG Link; these 49 quests are all-races on live too, but each
-- starts at one side's object or hands in in one side's city, so he limits them to that side. Same in-game effect as live's (the
-- other side cannot use the object); a later live sniff may show live does it another way.

-- 1. The Lost Scout (95147, Riverglades, Alliance): Scout Bolain cannot be found. Not yet tested in game.
--    Scout Bolain (260026) gives the quest. His one spawn (guid 26002600) is at -8665.33, -3045.97, height
--    199.926, which is exactly the height of the terrain there (199.93). On the server's walking map that x, y
--    has two floors: the terrain at 200.19, which cannot be reached from the ground around the spot, and a
--    surface at 204.72 that can. A player who walked to the spot was saved 17 yards away at height 206.9, on
--    that upper surface, and could not see him. There is no water there. So the ground players walk on here is
--    an object lying 4 to 6 yards above the terrain, and he stands under it. His x, y is kept, only the height
--    changes. The walking map lies 0.1 to 0.4 yards above the real ground (0.26 at this spot's terrain), so the
--    file uses 204.5.
UPDATE creature SET position_z = 204.5, VerifiedBuild = 20261205
 WHERE guid = 26002600 AND id = 260026 AND map = 0 AND VerifiedBuild = 0
   AND ABS(position_x - (-8665.33)) < 0.01 AND ABS(position_y - (-3045.97)) < 0.01 AND ABS(position_z - 199.926) < 0.01;

-- 7. Scarab Shells (2865, Tanaris, both factions): Tran'rek in Gadgetzan does not offer it. Not yet tested in game.
--    THIS ONE IS A JUDGEMENT, see the end of this note.
--    The server offers Scarab Shells only after "Tran'rek" (2864), a quest from Krazek in Booty Bay that does
--    nothing but send you to Tran'rek. Guides for the official game disagree on whether that lead-in is needed:
--    two call it optional, one calls it required. The developers' own rule for such pairs, in their update file
--    2026_12_02_63, is: a lead-in quest only points the way, and the quest after it needs nothing. That file
--    frees every pair it can recognise by the lead-in's mark (BreadcrumbForQuestId). This pair has no such mark,
--    so it was not freed. The file applies the developers' rule to it: Scarab Shells no longer needs the lead-in.
--    Krazek still offers "Tran'rek" until you take Scarab Shells (the server's own condition, unchanged).
--    The quest table has no column for a mark, so the mark goes into the note of that condition row, and Undo
--    looks for it there.
--    What is a judgement: that the official game does not need the lead-in. Without this fix the quest can
--    still be had: take "Tran'rek" from Krazek first.
UPDATE quest_template_addon a
  JOIN conditions c ON c.SourceTypeOrReferenceId = 19 AND c.SourceGroup = 0 AND c.SourceEntry = 2864
                         AND c.ConditionTypeOrReference = 14 AND c.ConditionValue1 = 2865
   SET a.PrevQuestID = 0,
       c.Comment = CONCAT(c.Comment, ' | COMMUNITYFIX: quest 2865 no longer needs 2864 first (PrevQuestID was 2864)')
 WHERE a.ID = 2865 AND a.PrevQuestID = 2864 AND c.Comment NOT LIKE '%COMMUNITYFIX:%';

-- 8. The Exorcism (1955, mages) and Cleansing of the Orb of Orahil (4961, warlocks), Dustwallow Marsh: Tabetha
--    walks her round and no demon comes, and after 3 minutes the quest fails. Also her quest Mana Surges
--    (1957), and the lines of Curator Thorius after Proof of Deed (3182, Ironforge).
--    Tested in game: The Exorcism (2026-12-05, the demon comes) and Mana Surges (2026-12-06, the rift opens
--    and the Mana Surges come). Not yet tested: the warlock quest and Curator Thorius.
--    ONE PART IS REBUILT, see the end of this note.
--    Taking the quest makes Tabetha say a line, start a walk (path 820049610) and put her quest marker away.
--    Two steps belong to that walk: one at point 6, where the path waits 6 seconds, and one at point 11, back
--    at her place. The server filed both under creature 4961 (Dashel Stonefist, Stormwind) instead of Tabetha
--    (6546): 4961 is the number of the quest script, not of a creature. A walking step only runs on the
--    creature that walks, so nothing happens. The same slip hit two more walks: Tabetha's walk for Mana Surges
--    (path 820019570, steps filed under creature 1957) and the walk of Curator Thorius (path 820031820, step
--    filed under creature 3182).
--    Mana Surges and Thorius: the steps themselves are right (open the rift, quest marker back; Thorius says
--    his lines). The file copies them, unchanged, onto the creature that walks.
--    The Exorcism: the two filed steps point at lists that hold the steps of another creature (Tiev Mordune,
--    7007), so the real ones are not in the database. The file rebuilds them after her Mana Surges walk, which
--    is complete: at the waiting point she casts, at the end she gets her quest marker back. The cast is "Summon
--    Demon of the Orb" (spell 9097): in the game's own data it takes 5 seconds and calls creature 6549, the
--    target of both quests, for 3 minutes, which is also the time limit of both quests.
--    What is rebuilt and not read from the server: those two steps. Whether the original did more at these
--    points (a line of text, for example) is not in the data.
--    Skipped where the walking creature already has a step for its path.
--    After applying: restart the server. A quest that failed before has to be abandoned and taken again.
INSERT INTO smart_scripts
 (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags,
  event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string,
  action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string,
  target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment)
SELECT v.* FROM (
 SELECT 6546 AS entryorguid, 0 AS source_type, 7 AS id, 0 AS link, '' AS Difficulties, 40 AS event_type, 0 AS event_phase_mask, 100 AS event_chance, 0 AS event_flags,
        6 AS event_param1, 820049610 AS event_param2, 0 AS event_param3, 0 AS event_param4, 0 AS event_param5, '' AS event_param_string,
        11 AS action_type, 9097 AS action_param1, 0 AS action_param2, 0 AS action_param3, 0 AS action_param4, 0 AS action_param5, 0 AS action_param6, 0 AS action_param7, '' AS action_param_string,
        1 AS target_type, 0 AS target_param1, 0 AS target_param2, 0 AS target_param3, 0 AS target_param4, '' AS target_param_string, 0 AS target_x, 0 AS target_y, 0 AS target_z, 0 AS target_o,
        'COMMUNITYFIX: Tabetha - waypoint 6 of path 820049610 - cast Summon Demon of the Orb (rebuilt step)' AS comment
 UNION ALL SELECT 6546, 0, 8, 0, '', 40, 0, 100, 0, 11, 820049610, 0, 0, 0, '', 82, 3, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
        'COMMUNITYFIX: Tabetha - waypoint 11 of path 820049610 - add npc flags gossip and quest giver (rebuilt step)'
) v
 WHERE EXISTS (SELECT 1 FROM smart_scripts a JOIN smart_scripts l ON l.source_type = 9 AND l.entryorguid = a.action_param1
                WHERE a.entryorguid = 6546 AND a.source_type = 0 AND a.action_type = 80 AND l.action_type = 53 AND l.action_param2 = 820049610)
   AND NOT EXISTS (SELECT 1 FROM smart_scripts x WHERE x.entryorguid = 6546 AND x.source_type = 0
                    AND (x.id IN (7, 8) OR (x.event_type = 40 AND x.event_param2 = 820049610)));
INSERT INTO smart_scripts
 (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags,
  event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string,
  action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string,
  target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment)
SELECT 6546, 0, CASE m.event_param1 WHEN 5 THEN 9 ELSE 10 END, m.link, m.Difficulties, m.event_type, m.event_phase_mask, m.event_chance, m.event_flags,
       m.event_param1, m.event_param2, m.event_param3, m.event_param4, m.event_param5, m.event_param_string,
       m.action_type, m.action_param1, m.action_param2, m.action_param3, m.action_param4, m.action_param5, m.action_param6, m.action_param7, m.action_param_string,
       m.target_type, m.target_param1, m.target_param2, m.target_param3, m.target_param4, m.target_param_string, m.target_x, m.target_y, m.target_z, m.target_o,
       CONCAT('COMMUNITYFIX: copy of the step filed under creature 1957 | ', m.comment)
  FROM smart_scripts m
 WHERE m.entryorguid = 1957 AND m.source_type = 0 AND m.event_type = 40 AND m.event_param2 = 820019570 AND m.event_param1 IN (5, 9)
   AND (SELECT COUNT(*) FROM smart_scripts c WHERE c.entryorguid = 1957 AND c.source_type = 0 AND c.event_type = 40 AND c.event_param2 = 820019570) = 2
   AND EXISTS (SELECT 1 FROM smart_scripts a JOIN smart_scripts l ON l.source_type = 9 AND l.entryorguid = a.action_param1
                WHERE a.entryorguid = 6546 AND a.source_type = 0 AND a.action_type = 80 AND l.action_type = 53 AND l.action_param2 = 820019570)
   AND NOT EXISTS (SELECT 1 FROM smart_scripts x WHERE x.entryorguid = 6546 AND x.source_type = 0
                    AND (x.id IN (9, 10) OR (x.event_type = 40 AND x.event_param2 = 820019570)));
INSERT INTO smart_scripts
 (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags,
  event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string,
  action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string,
  target_type, target_param1, target_param2, target_param3, target_param4, target_param_string, target_x, target_y, target_z, target_o, comment)
SELECT 8256, 0, 4, m.link, m.Difficulties, m.event_type, m.event_phase_mask, m.event_chance, m.event_flags,
       m.event_param1, m.event_param2, m.event_param3, m.event_param4, m.event_param5, m.event_param_string,
       m.action_type, m.action_param1, m.action_param2, m.action_param3, m.action_param4, m.action_param5, m.action_param6, m.action_param7, m.action_param_string,
       m.target_type, m.target_param1, m.target_param2, m.target_param3, m.target_param4, m.target_param_string, m.target_x, m.target_y, m.target_z, m.target_o,
       CONCAT('COMMUNITYFIX: copy of the step filed under creature 3182 | ', m.comment)
  FROM smart_scripts m
 WHERE m.entryorguid = 3182 AND m.source_type = 0 AND m.event_type = 40 AND m.event_param2 = 820031820 AND m.event_param1 = 3
   AND (SELECT COUNT(*) FROM smart_scripts c WHERE c.entryorguid = 3182 AND c.source_type = 0 AND c.event_type = 40 AND c.event_param2 = 820031820) = 1
   AND EXISTS (SELECT 1 FROM smart_scripts a JOIN smart_scripts l ON l.source_type = 9 AND l.entryorguid = a.action_param1
                WHERE a.entryorguid = 8256 AND a.source_type = 0 AND a.action_type = 80 AND l.action_type = 53 AND l.action_param2 = 820031820)
   AND NOT EXISTS (SELECT 1 FROM smart_scripts x WHERE x.entryorguid = 8256 AND x.source_type = 0
                    AND (x.id = 4 OR (x.event_type = 40 AND x.event_param2 = 820031820)));

-- 9. Favored of Elune? (3661, The Hinterlands): 13 of the 92 Wildkin Feathers lie under the ground. Not yet tested
--    in game.
--    The feathers (object 153239) are one pool of 92 places, 44 of them filled at a time. 79 places are stored at
--    exactly the height of the ground. The other 13 are stored 2 to 26 yards below it: they lie in one stretch
--    of the eastern Hinterlands (x 45 to 423, y -3890 to -3603) where the ground of this world is higher than
--    the stored heights, and the creatures placed there stand on the higher ground. A feather under the ground
--    cannot be seen or picked up, so about 6 of the 44 feathers in the world are lost at any time.
--    Each of the 13 keeps its x, y and is lifted to the height of the ground at that spot, which is how the
--    other 79 are stored. The quest can be finished without this fix: 79 places are fine.
--    After applying: restart the server.
UPDATE gameobject g JOIN (
  SELECT 30046195 AS guid, 119.937 AS oldz, 122.95 AS newz
  UNION ALL SELECT 30046202, 116.064, 138.62
  UNION ALL SELECT 30046203, 114.493, 128.12
  UNION ALL SELECT 30046206, 119.589, 140.03
  UNION ALL SELECT 30046207, 117.13, 124.56
  UNION ALL SELECT 30046208, 117.339, 119.37
  UNION ALL SELECT 30046211, 118.609, 141.56
  UNION ALL SELECT 30046212, 126.21, 135.93
  UNION ALL SELECT 30046213, 117.454, 121.28
  UNION ALL SELECT 30046216, 120.69, 137.71
  UNION ALL SELECT 30046218, 118.665, 128.69
  UNION ALL SELECT 30046221, 121.155, 146.93
  UNION ALL SELECT 30046222, 118.196, 129.54
) v ON v.guid = g.guid
   SET g.position_z = v.newz, g.VerifiedBuild = 20261205
 WHERE g.id = 153239 AND g.map = 0 AND g.VerifiedBuild = 0 AND ABS(g.position_z - v.oldz) < 0.01;

-- 10. Return to Ironforge (2977) and Return to Thunder Bluff (2967), Tanaris: the Uldum Pedestal gives both
--     quests to everybody. Not yet tested in game.
--     Both sides do the Uldum chain, and both reach the Uldum Pedestal with The Stone Watcher (2954). The
--     pedestal then offers two quests. Return to Ironforge is handed in to Historian Karnik in Ironforge and
--     leads on to High Explorer Magellas there. Return to Thunder Bluff is handed in to Nara Wildmane in
--     Thunder Bluff and leads on to Sage Truthseeker there. So each belongs to one side.
--     Neither quest says so: the race limit of both is "everybody". An Alliance character is offered Return to
--     Thunder Bluff too, and a Horde character Return to Ironforge. The wrong one then sits in the log and can
--     never be handed in, because the one who takes it stands in the other side's city.
--     The file gives each quest the race limit the server itself uses for one-sided quests (the Alliance
--     value is on 5,981 quests, the Horde value on 5,895). The rest of the chain needs no limit: its quests
--     start in Ironforge or Thunder Bluff.
--     If the wrong quest is in your log already: abandon it. After applying: restart the server.
UPDATE quest_template SET AllowableRaces = 12261800583900083122, VerifiedBuild = 20261205
 WHERE ID = 2967 AND AllowableRaces = 18446744073709551615 AND VerifiedBuild = 15595;
UPDATE quest_template SET AllowableRaces = 6130900294268439629, VerifiedBuild = 20261205
 WHERE ID = 2977 AND AllowableRaces = 18446744073709551615 AND VerifiedBuild = 66102;

-- 11. Quests that only one side's objects hand out show their "!" to the other side as well: 47 quests, for
--     example Venom Bottles (2933) in The Hinterlands. Not yet tested in game.
--     Some quests start at an object that belongs to one side: a wanted poster in a town, a crate, the Venom
--     Bottles in the Witherbark villages. The object's own data says so (its faction, and the mark "only for
--     those who may use it"), and the other side cannot use it. But the quest's race limit is "everybody". So
--     the server tells the other side's players that the quest is there for them: they see the "!" over the
--     object, and nothing happens when they click it.
--     The file gives each such quest the race limit of the side its objects belong to (the same two values as
--     in 10). It takes only quests that are open to everybody, start at nothing but such objects, and are not
--     handed in to the other side. Who can take the quest does not change: only the false "!" goes away.
--     The developers limited nine quests of this kind in the same way; these 47 were left over.
--     Alliance: 45 Discover Rolf's Fate, 71 Report to Thomas, 74 The Legend of Stalvan, 169 WANTED: Gath'Ilzogg, 180
--     WANTED: Lieutenant Fangore, 225 The Weathered Grave, 230 Sven's Camp, 256 WANTED: Chok'sul, 283 A Dark Threat
--     Looms, 284 The Search Continues, 286 Return the Statuette, 311 Return to Marleth, 324 The Lost Ingots, 328 The
--     Hidden Key, 329 The Spy Revealed!, 417 A Pilot's Revenge, 510 Foreboding Plans, 511 Encrypted Letter, 632 The
--     Thandol Span, 684 WANTED: Marez Cowl, 685 WANTED: Otto and Falconcrest, 720 A Sign of Hope, 739 Murdaloc, 949
--     The Twilight Camp, 1055 Raene's Cleansing, 1455 The Karnitol Shipwreck, 2940 Feralas: A History, 4740 WANTED:
--     Murkdeep!, 4863 Enraged Wildkin.
--     Horde: 100 Call of Water, 398 WANTED: Maggot Eye, 410 The Dormant Shade, 431 Candles of Beckoning, 439 Rot
--     Hide Clues, 461 The Hidden Niche, 478 Maps and Runes, 585 Speaking with Nezzliok, 586 Speaking with Gan'zulah,
--     588 The Fate of Yenniku, 751 The Ravaged Caravan, 1261 Marg Speaks, 2782 Rin'ji's Secret, 2933 Venom Bottles,
--     4081 KILL ON SIGHT: Dark Iron Dwarves, 4082 KILL ON SIGHT: High Ranking Dark Iron Officials, 7861 WANTED: Vile
--     Priestess Hexx and Her Minions, 7862 Job Opening: Guard Captain of Revantusk Village.
--     After applying: restart the server.
UPDATE quest_template q JOIN (
  SELECT 45 AS id, 69497 AS vb
  UNION ALL SELECT 71, 69497
  UNION ALL SELECT 74, 64978
  UNION ALL SELECT 169, 69497
  UNION ALL SELECT 180, 69497
  UNION ALL SELECT 225, 66102
  UNION ALL SELECT 230, 69497
  UNION ALL SELECT 256, 69497
  UNION ALL SELECT 283, 20182
  UNION ALL SELECT 284, 69497
  UNION ALL SELECT 286, 66102
  UNION ALL SELECT 311, 66102
  UNION ALL SELECT 324, 64978
  UNION ALL SELECT 328, 66384
  UNION ALL SELECT 329, 64743
  UNION ALL SELECT 417, 63796
  UNION ALL SELECT 510, 69497
  UNION ALL SELECT 511, 23911
  UNION ALL SELECT 632, 64743
  UNION ALL SELECT 684, 69497
  UNION ALL SELECT 685, 69497
  UNION ALL SELECT 720, 23911
  UNION ALL SELECT 739, 66384
  UNION ALL SELECT 949, 27843
  UNION ALL SELECT 1055, 64978
  UNION ALL SELECT 1455, 69497
  UNION ALL SELECT 2940, 20182
  UNION ALL SELECT 4740, 69497
  UNION ALL SELECT 4863, 20444
) v ON v.id = q.ID
   SET q.AllowableRaces = 6130900294268439629, q.VerifiedBuild = 20261205
 WHERE q.AllowableRaces = 18446744073709551615 AND q.VerifiedBuild = v.vb
   AND NOT EXISTS (SELECT 1 FROM creature_queststarter s WHERE s.quest = q.ID);
UPDATE quest_template q JOIN (
  SELECT 100 AS id, 19865 AS vb
  UNION ALL SELECT 398, 69497
  UNION ALL SELECT 410, 15595
  UNION ALL SELECT 431, 15595
  UNION ALL SELECT 439, 66102
  UNION ALL SELECT 461, 66384
  UNION ALL SELECT 478, 64978
  UNION ALL SELECT 585, 69497
  UNION ALL SELECT 586, 69497
  UNION ALL SELECT 588, 20444
  UNION ALL SELECT 751, 69497
  UNION ALL SELECT 1261, 69497
  UNION ALL SELECT 2782, 24330
  UNION ALL SELECT 2933, 66102
  UNION ALL SELECT 4081, 66384
  UNION ALL SELECT 4082, 66384
  UNION ALL SELECT 7861, 65655
  UNION ALL SELECT 7862, 66102
) v ON v.id = q.ID
   SET q.AllowableRaces = 12261800583900083122, q.VerifiedBuild = 20261205
 WHERE q.AllowableRaces = 18446744073709551615 AND q.VerifiedBuild = v.vb
   AND NOT EXISTS (SELECT 1 FROM creature_queststarter s WHERE s.quest = q.ID);

-- 12. Repurposed Totems (86616, The Hinterlands, Alliance): the Vilebranch Totems on the ground are missing.
--     Tested in game on 2026-12-06: it works. THIS ONE IS A REBUILD, see the end of this note.
--     The quest wants 12 Vilebranch Totems. Its text says: some the trolls carry, some they place as wards
--     around their altar. The server has only the carried ones: Vilebranch Soothsayers (22 in the world) drop
--     one in about 10 kills. The totems on the ground are an object (669105) that the server does not have at
--     all: no object data, no loot, none placed. The quest database lists it at 8 spots on the Altar of Zul,
--     and recordings of the official game, quoted by a public guide project, have more totems picked up from
--     the ground than taken from Soothsayers (30 against 12).
--     The file makes the object and places it on those 8 spots, at the height of the server's walking map
--     that can be walked to (two spots are on the altar's top platform). A ninth listed spot, in Aerie
--     Peak about 84 yards from the quest giver, is left out.
--     What is rebuilt, because the object is not in the server's data:
--     - Its settings are those of the Gnarlpine Totem (668482), a pick-up totem of the same game version that
--       the server has recorded data for: opened the same way, one totem every time, only for players on the
--       quest, back after 2 minutes.
--     - Its look is the Witherbark Totem Bundle, a forest troll totem the game's files have, at that
--       object's size. The official look is not known.
--     The Soothsayers' drop chance is not changed. After applying: restart the server.
INSERT INTO gameobject_template
 (entry, type, displayId, name, IconName, castBarCaption, unk1, size, Data0, Data1, Data20, ContentTuningId, RequiredLevel, AIName, ScriptName,
  StringId, VerifiedBuild)
SELECT 669105, 3, 1708, 'Vilebranch Totem', '', '', '', 0.8, 43, 669105, 4097, 0, 0, '', '', NULL, 20261205 FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM gameobject_template t WHERE t.entry = 669105)
   AND NOT EXISTS (SELECT 1 FROM gameobject g WHERE g.id = 669105)
   AND NOT EXISTS (SELECT 1 FROM gameobject_loot_template l WHERE l.Entry = 669105 OR l.Item = 279225)
   AND NOT EXISTS (SELECT 1 FROM gameobject_questitem i WHERE i.GameObjectEntry = 669105)
   AND EXISTS (SELECT 1 FROM quest_objectives o WHERE o.QuestID = 86616 AND o.ObjectID = 279225)
   AND EXISTS (SELECT 1 FROM gameobject_template m WHERE m.entry = 668482 AND m.type = 3 AND m.Data0 = 43 AND m.Data20 = 4097);
INSERT INTO gameobject_loot_template (Entry, ItemType, Item, Chance, QuestRequired, LootMode, GroupId, MinCount, MaxCount, Comment)
SELECT 669105, 0, 279225, 100, 1, 1, 0, 1, 1, 'COMMUNITYFIX: Vilebranch Totem on the ground - quest 86616' FROM DUAL
 WHERE EXISTS (SELECT 1 FROM gameobject_template t WHERE t.entry = 669105 AND t.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM gameobject_loot_template l WHERE l.Entry = 669105);
INSERT INTO gameobject_questitem (GameObjectEntry, Idx, ItemId, VerifiedBuild)
SELECT 669105, 0, 279225, 20261205 FROM DUAL
 WHERE EXISTS (SELECT 1 FROM gameobject_template t WHERE t.entry = 669105 AND t.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM gameobject_questitem i WHERE i.GameObjectEntry = 669105);
INSERT INTO gameobject
 (guid, id, map, zoneId, areaId, spawnDifficulties, phaseUseFlags, PhaseId, PhaseGroup, terrainSwapMap, position_x, position_y, position_z, orientation,
  rotation0, rotation1, rotation2, rotation3, spawntimesecs, animprogress, state, ScriptName, StringId, VerifiedBuild)
SELECT v.guid, 669105, 0, 0, 0, '0', 0, 0, 0, -1, v.x, v.y, v.z, v.o, 0, 0, v.r2, v.r3, 120, 255, 1, '', NULL, 20261205 FROM (
 SELECT 987604201 AS guid, -209.37 AS x, -3352.55 AS y, 135.85 AS z, 4.292 AS o, 0.839082 AS r2, -0.544006 AS r3
 UNION ALL SELECT 987604202, -235.03, -3374.49, 140.1, 0.409, 0.203078, 0.979163
 UNION ALL SELECT 987604203, -182.16, -3377.95, 130.72, 2.809, 0.986205, 0.165531
 UNION ALL SELECT 987604204, -276.87, -3389.12, 152.22, 5.209, 0.51164, -0.8592
 UNION ALL SELECT 987604205, -212.19, -3407.22, 144.65, 1.326, 0.615484, 0.788149
 UNION ALL SELECT 987604206, -289.96, -3428.01, 187.48, 3.725, 0.957755, -0.287584
 UNION ALL SELECT 987604207, -224.51, -3441.48, 153.87, 6.125, 0.07901, -0.996874
 UNION ALL SELECT 987604208, -263.78, -3456.49, 189.66, 2.242, 0.900536, 0.434782
) v
 WHERE EXISTS (SELECT 1 FROM gameobject_template t WHERE t.entry = 669105 AND t.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM gameobject g WHERE g.id = 669105)
   AND NOT EXISTS (SELECT 1 FROM gameobject g WHERE g.guid BETWEEN 987604201 AND 987604299);

-- 13. The Orphan chain (96797, 96798, 96811, 96799, 96812; Blasted Lands, Alliance): the rescued Sergeant
--     Danneth is an enemy, and the order of the chain is not set. Not yet tested in game.
--     THE FACTION IS A JUDGEMENT, see the end of this note.
--     The chain: The Orphan -> Into the Darkness -> Escaping the Shadows -> A Heavy Responsibility ->
--     Thicker Than Water. The server has Sergeant Danneth twice: in the Serpent's Coil cave (266508, the one
--     you find and walk out) and back at Nethergarde Keep (266593, top floor), where "A Heavy Responsibility"
--     ends and "Thicker Than Water" starts.
--     a) The one in the keep has faction 1630. That faction is hostile to everybody (Scourge monsters use it),
--        so the game treats him as an enemy and you cannot speak with him: "A Heavy Responsibility" cannot be
--        finished and "Thicker Than Water" cannot be taken. No other NPC that gives quests has that faction.
--        The file gives him faction 12 (Stormwind), which is what the server has for the same man in the cave.
--     b) In the quest database each quest of the chain needs the one before it. The server has that link only
--        for the last quest, so the lieutenant offers "Into the Darkness" (find him) and "A Heavy
--        Responsibility" (speak with him at the keep) together. The file sets the three missing links.
--        The table that holds the order has no column for a mark, so the mark is on the quest's own row
--        (quest_template.VerifiedBuild), and Undo looks for it there.
--     Judgement: the faction of the keep's sergeant is in no data the game ships. 12 is the server's own
--     value for his other copy. The soldiers around him have 1575 (Nethergarde), which would work as well.
--     Not changed: he stands in the keep also before you have rescued him. How the game hides him until then
--     is not in the data. A quest that is already in your log stays there.
--     After applying: restart the server.
UPDATE creature_template t
  JOIN creature_template c ON c.entry = 266508 AND c.faction = 12
   SET t.faction = 12, t.VerifiedBuild = 20261205
 WHERE t.entry = 266593 AND t.faction = 1630 AND t.VerifiedBuild = -1;
UPDATE quest_template_addon a JOIN quest_template q ON q.ID = a.ID
   SET a.PrevQuestID = 96797, q.VerifiedBuild = 20261205
 WHERE a.ID = 96798 AND a.PrevQuestID = 0 AND a.NextQuestID = 0 AND a.ExclusiveGroup = 0 AND q.VerifiedBuild = 71139
   AND EXISTS (SELECT 1 FROM creature_queststarter s WHERE s.quest = 96797);
UPDATE quest_template_addon a JOIN quest_template q ON q.ID = a.ID
   SET a.PrevQuestID = 96798, q.VerifiedBuild = 20261205
 WHERE a.ID = 96811 AND a.PrevQuestID = 0 AND a.NextQuestID = 0 AND a.ExclusiveGroup = 0 AND q.VerifiedBuild = 71139
   AND EXISTS (SELECT 1 FROM creature_queststarter s WHERE s.quest = 96798);
UPDATE quest_template q SET q.VerifiedBuild = 20261205
 WHERE q.ID = 96799 AND q.VerifiedBuild = 0
   AND NOT EXISTS (SELECT 1 FROM quest_template_addon a WHERE a.ID = 96799)
   AND EXISTS (SELECT 1 FROM creature_queststarter s WHERE s.quest = 96811);
INSERT INTO quest_template_addon
 (ID, MaxLevel, AllowableClasses, SourceSpellID, PrevQuestID, NextQuestID, ExclusiveGroup, BreadcrumbForQuestId, RewardMailTemplateID,
  RewardMailDelay, RequiredSkillID, RequiredSkillPoints, RequiredMinRepFaction, RequiredMaxRepFaction, RequiredMinRepValue,
  RequiredMaxRepValue, ProvidedItemCount, SpecialFlags, ScriptName)
SELECT 96799, 0, 0, 0, 96811, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '' FROM DUAL
 WHERE EXISTS (SELECT 1 FROM quest_template q WHERE q.ID = 96799 AND q.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM quest_template_addon a WHERE a.ID = 96799);

-- 14. Fourteen ordinary monsters are marked "a kill gives no experience". Not yet tested in game.
--     THE LIST IS A JUDGEMENT, see the end of this note.
--     A monster row can carry a mark for "a kill gives no experience" (creature_template.flags_extra, value
--     64). Party bots refuse to fight a monster with that mark outside a dungeon: the bot log says
--     "drops <monster> (no-XP kill)", and the bot then stands idle while its group fights. On the test server
--     every monster kind the bots refused that way carries the mark, and no kind without it was refused.
--     These fourteen carry it: Spitelash Screamer, Serpent Guard, Myrmidon, Battlemaster and Enchantress
--     (Azshara), Vile Fin Tidehunter and Oracle (Silverpine), Silithid Grub and Swarmer (The Barrens), Dust
--     Devil (Westfall), Blood Seeker (Shadowfang Keep), Lord Azrethoc (Desolace), Gor'tesh (Burning Steppes)
--     and Grundig Darkcloud (Stonetalon). The monsters standing next to them do not: Spitelash Warrior and
--     Siren, seven other Vile Fin murlocs, Silithid Creeper.
--     Where the mark comes from: these rows are those of a later game version, in which several of them are
--     shot by the dozen from a vehicle (First Degree Mortar: 60 Myrmidons; Extermination: 30 Battlemasters;
--     Iterating Upon Success: 50 Oracles). In this game they are ordinary monsters: each has a classic level
--     and a loot table from the classic data, is placed in the world and is hostile to both sides, and five
--     of them are the kill goal of a quest of this game (Slay the Spitelash, Reclaiming Ravencrest, The
--     Corrupter, Kill Grundig Darkcloud). The file takes the mark off these fourteen.
--     Judgement: the game ships no list of the monsters that should give no experience in the classic world.
--     The rule used: the row carries the mark, is placed, has a classic level and a loot table from the
--     classic data, can be attacked, is hostile to both sides, and is no critter, no trigger and no NPC with
--     a job. About 3,760 other placed rows with the mark are left alone: vendors and other NPCs, guards,
--     critters, summoned helpers, and dungeon and raid monsters without a loot table of that kind.
--     After applying: restart the server.
UPDATE creature_template t
  JOIN (SELECT 832 e, 14 f UNION ALL SELECT 1768, 18 UNION ALL SELECT 1908, 18 UNION ALL SELECT 3251, 413
        UNION ALL SELECT 3252, 413 UNION ALL SELECT 3868, 24 UNION ALL SELECT 5760, 90 UNION ALL SELECT 6193, 74
        UNION ALL SELECT 6194, 74 UNION ALL SELECT 6196, 74 UNION ALL SELECT 7885, 74 UNION ALL SELECT 7886, 74
        UNION ALL SELECT 9176, 40 UNION ALL SELECT 11858, 16) x ON x.e = t.entry AND x.f = t.faction
   SET t.flags_extra = t.flags_extra - 64, t.VerifiedBuild = 20261205
 WHERE (t.flags_extra & 64) = 64 AND t.VerifiedBuild = 69497 AND t.npcflag = 0
   AND EXISTS (SELECT 1 FROM creature_classic_level l WHERE l.entry = t.entry)
   AND EXISTS (SELECT 1 FROM creature c WHERE c.id = t.entry);

-- 15. Report to Rageroar (Azshara): the gatekeeper who takes the quest attacks the player. Not yet tested
--     in game. THE FACTION IS A JUDGEMENT, see the end of this note.
--     Ekkal sends the player to Gatekeeper Rageroar (236573, north-east Azshara), who takes Report to
--     Rageroar and three more quests and gives three. His row has faction 414, Timbermaw Hold. The game's own
--     faction table starts every player 3,500 points below neutral with Timbermaw Hold, and at war with it.
--     So he attacks on sight, cannot be spoken to, and party bots fight him.
--     The quest asks for no reputation, the quest database lists none for it either, and the ten quests of
--     Ekkal and of Rageroar himself give 950 points together. So no player who is sent to him can be on
--     speaking terms with him.
--     His row was made by hand for this server (it carries no build number of the game). The furbolgs a new
--     player has to reach have faction 35, friendly to everybody: Ekkal, who sends the player to him, and
--     Grazle, Nafien and Salfa. The file gives Gatekeeper Rageroar faction 35.
--     Left alone: the old gatekeeper of the same name (6651, no quests, stands elsewhere in Azshara) and the
--     three furbolgs inside Timbermaw Hold (Gorn One Eye, Meilosh, Kernda), who were always behind a
--     reputation wall.
--     Judgement: the game data on the server does not say which faction he has in the real game. 35 is the
--     value of the furbolg who sends the player to him. To skip, delete this block.
--     After applying: restart the server.
UPDATE creature_template t
   SET t.faction = 35, t.VerifiedBuild = 20261205
 WHERE t.entry = 236573 AND t.faction = 414 AND t.VerifiedBuild = 0;

-- 16. Your Final Reward (89053, Azshara, Alliance): the quest cannot be finished, Saria's Knapsack does
--     nothing. Not yet tested in game. A REBUILD, see the end of this note.
--     Saria Fairmoon (239831) gives the quest. Its one goal, "See what Saria has to show you", is a kill
--     credit for Saria herself. The quest is handed in at Saria's Knapsack, the object beside her, which then
--     gives Ill Tidings: "With Saria's true intentions revealed, and a bag of powerful artifacts in hand".
--     On the server nothing ever gives that credit: Saria is friendly, has no talk window, and her only
--     script row is a spell she casts in a fight (its comment names the abilities list of the game's database
--     site as the source). So she is meant to be fought, and the fight is missing.
--     The developers built two such NPCs themselves, Clubtoe (Digging for Answers) and Tazzik (Tazzik's
--     Dues): a talk option that shows only while the quest is taken and not complete; choosing it closes the
--     window, turns the NPC hostile and makes it attack; on evade or respawn it is friendly again. The kill
--     then counts for the goal. The file gives Saria the same five script rows, a talk window with the plain
--     greeting the server already has (text 68, "Greetings"), and one option.
--     What is rebuilt and not read from the game: that it starts from a talk option (the quest database marks
--     the goal as "interact"), and the words of the option, "What did you want to show me?". Whatever she
--     says or does before the fight in the real game is not in the data, so she says nothing.
--     Skipped where Saria already has a talk window or a script row of this kind.
--     After applying: restart the server. The quest need not be taken again.
INSERT INTO creature_template_gossip (CreatureID, MenuID, VerifiedBuild)
SELECT 239831, 987600001, 20261205 FROM DUAL
 WHERE EXISTS (SELECT 1 FROM creature_template t
                WHERE t.entry = 239831 AND t.faction = 35 AND t.AIName = 'SmartAI' AND t.ScriptName = '')
   AND EXISTS (SELECT 1 FROM quest_objectives o WHERE o.QuestID = 89053 AND o.Type = 0 AND o.ObjectID = 239831)
   AND EXISTS (SELECT 1 FROM npc_text n WHERE n.ID = 68)
   AND NOT EXISTS (SELECT 1 FROM creature_template_gossip g WHERE g.CreatureID = 239831)
   AND NOT EXISTS (SELECT 1 FROM gossip_menu m WHERE m.MenuID = 987600001)
   AND NOT EXISTS (SELECT 1 FROM gossip_menu_option o WHERE o.MenuID = 987600001 OR o.GossipOptionID = 987600001)
   AND NOT EXISTS (SELECT 1 FROM conditions c WHERE c.SourceTypeOrReferenceId IN (14, 15) AND c.SourceGroup = 987600001)
   AND NOT EXISTS (SELECT 1 FROM smart_scripts s WHERE s.source_type = 0 AND s.entryorguid = 239831
                    AND (s.id BETWEEN 1 AND 5 OR s.event_type IN (19, 62, 64) OR s.action_type IN (2, 33)));
INSERT INTO gossip_menu (MenuID, TextID, VerifiedBuild)
SELECT 987600001, 68, 20261205 FROM DUAL
 WHERE EXISTS (SELECT 1 FROM creature_template_gossip g
                WHERE g.CreatureID = 239831 AND g.MenuID = 987600001 AND g.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM gossip_menu m WHERE m.MenuID = 987600001);
INSERT INTO gossip_menu_option
 (MenuID, GossipOptionID, OptionID, OptionNpc, OptionText, OptionBroadcastTextID, Language, Flags, ActionMenuID, ActionPoiID,
  GossipNpcOptionID, BoxCoded, BoxMoney, BoxText, BoxBroadcastTextID, SpellID, OverrideIconID, VerifiedBuild)
SELECT 987600001, 987600001, 0, 0, 'What did you want to show me?', 0, 0, 0, 0, 0, NULL, 0, 0, NULL, 0, NULL, NULL, 20261205 FROM DUAL
 WHERE EXISTS (SELECT 1 FROM creature_template_gossip g
                WHERE g.CreatureID = 239831 AND g.MenuID = 987600001 AND g.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM gossip_menu_option o WHERE o.MenuID = 987600001 OR o.GossipOptionID = 987600001);
INSERT INTO conditions
 (SourceTypeOrReferenceId, SourceGroup, SourceEntry, SourceId, ElseGroup, ConditionTypeOrReference, ConditionTarget,
  ConditionValue1, ConditionValue2, ConditionValue3, ConditionStringValue1, NegativeCondition, ErrorType, ErrorTextId, ScriptName, Comment)
SELECT 15, 987600001, 0, 0, 0, 9, 0, 89053, 0, 0, '', 0, 0, 0, '',
       'COMMUNITYFIX: Saria Fairmoon - the talk option shows only while Your Final Reward is taken and not complete' FROM DUAL
 WHERE EXISTS (SELECT 1 FROM creature_template_gossip g
                WHERE g.CreatureID = 239831 AND g.MenuID = 987600001 AND g.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM conditions c WHERE c.SourceTypeOrReferenceId = 15 AND c.SourceGroup = 987600001);
INSERT INTO smart_scripts
 (entryorguid, source_type, id, link, Difficulties, event_type, event_phase_mask, event_chance, event_flags,
  event_param1, event_param2, event_param3, event_param4, event_param5, event_param_string,
  action_type, action_param1, action_param2, action_param3, action_param4, action_param5, action_param6, action_param7, action_param_string,
  target_type, target_param1, target_param2, target_param3, target_param4, target_param_string,
  target_x, target_y, target_z, target_o, comment)
SELECT v.* FROM (
 SELECT 239831 AS entryorguid, 0 AS source_type, 1 AS id, 2 AS link, '' AS Difficulties, 62 AS event_type, 0 AS event_phase_mask,
        100 AS event_chance, 0 AS event_flags, 987600001 AS event_param1, 0 AS event_param2, 0 AS event_param3, 0 AS event_param4,
        0 AS event_param5, '' AS event_param_string, 72 AS action_type, 0 AS action_param1, 0 AS action_param2, 0 AS action_param3,
        0 AS action_param4, 0 AS action_param5, 0 AS action_param6, 0 AS action_param7, '' AS action_param_string, 7 AS target_type,
        0 AS target_param1, 0 AS target_param2, 0 AS target_param3, 0 AS target_param4, '' AS target_param_string,
        0 AS target_x, 0 AS target_y, 0 AS target_z, 0 AS target_o,
        'COMMUNITYFIX: Saria Fairmoon - On gossip option What did you want to show me? - Close gossip (rebuilt)' AS comment
 UNION ALL SELECT 239831, 0, 2, 3, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 14, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
        'COMMUNITYFIX: Saria Fairmoon - Linked - Turn hostile (rebuilt)'
 UNION ALL SELECT 239831, 0, 3, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 49, 0, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 0, 0, 0, 0,
        'COMMUNITYFIX: Saria Fairmoon - Linked - Attack the player who asked (rebuilt)'
 UNION ALL SELECT 239831, 0, 4, 0, '', 7, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
        'COMMUNITYFIX: Saria Fairmoon - On evade - Friendly again (template faction) (rebuilt)'
 UNION ALL SELECT 239831, 0, 5, 0, '', 11, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
        'COMMUNITYFIX: Saria Fairmoon - On respawn - Friendly again (template faction) (rebuilt)'
) v
 WHERE EXISTS (SELECT 1 FROM creature_template_gossip g
                WHERE g.CreatureID = 239831 AND g.MenuID = 987600001 AND g.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM smart_scripts x WHERE x.source_type = 0 AND x.entryorguid = 239831 AND x.id BETWEEN 1 AND 5);

-- 17. Felfire Burn, Cauldron Bubble (86926, Azshara): only one Satyrweed Bramble. Not yet tested in game.
--     The quest wants 5 Satyrweed. A Satyrweed Bramble (507746) gives one every time to a player on the quest
--     and comes back after 2 minutes. The server has a single bramble (guid 47500108), standing on one of the
--     28 places the quest database lists for it. The other 27 are added: all on ground that can be walked to,
--     at the height of the terrain there (the walking map lies at most two thirds of a yard above it), and like
--     the server's own bramble, back after 2 minutes. Only when the server has exactly one bramble of its own
--     and none of these. After applying: restart the server.
INSERT INTO gameobject
 (guid, id, map, zoneId, areaId, spawnDifficulties, phaseUseFlags, PhaseId, PhaseGroup, terrainSwapMap,
  position_x, position_y, position_z, orientation, rotation0, rotation1, rotation2, rotation3, spawntimesecs, animprogress,
  state, ScriptName, StringId, VerifiedBuild)
SELECT v.guid, 507746, 1, 0, 0, '0', 0, 0, 0, -1, v.x, v.y, v.z, v.o, 0, 0, v.r2, v.r3, 120, 255, 1, '', NULL, 20261205 FROM (
 SELECT 987604301 AS guid, 4627.55 AS x, -6119.79 AS y, 103.30 AS z, 0.500 AS o, 0.247404 AS r2, 0.968912 AS r3
 UNION ALL SELECT 987604302, 4661.36, -6127.91, 100.85, 2.900, 0.992713, 0.120503
 UNION ALL SELECT 987604303, 4601.51, -6148.19, 102.58, 5.300, 0.472031, -0.881582
 UNION ALL SELECT 987604304, 4640.73, -6152.75, 101.63, 1.417, 0.650625, 0.759399
 UNION ALL SELECT 987604305, 4676.57, -6162.39, 106.53, 3.817, 0.943549, -0.331234
 UNION ALL SELECT 987604306, 4570.40, -6225.77, 100.72, 6.217, 0.033179, -0.999449
 UNION ALL SELECT 987604307, 4536.59, -6236.93, 100.27, 2.334, 0.919503, 0.393083
 UNION ALL SELECT 987604308, 4598.47, -6257.72, 107.76, 4.734, 0.699557, -0.714576
 UNION ALL SELECT 987604309, 4555.53, -6261.78, 103.96, 0.850, 0.412523, 0.910947
 UNION ALL SELECT 987604310, 4653.92, -6262.28, 111.23, 3.250, 0.998519, -0.054399
 UNION ALL SELECT 987604311, 4628.90, -6269.38, 109.17, 5.650, 0.311119, -0.950371
 UNION ALL SELECT 987604312, 4521.38, -6270.40, 108.77, 1.767, 0.773046, 0.634350
 UNION ALL SELECT 987604313, 4571.42, -6299.81, 110.52, 4.167, 0.871358, -0.490648
 UNION ALL SELECT 987604314, 4516.98, -6308.93, 117.23, 0.284, 0.141560, 0.989930
 UNION ALL SELECT 987604315, 4599.14, -6312.48, 115.26, 2.684, 0.973948, 0.226770
 UNION ALL SELECT 987604316, 4617.74, -6339.87, 117.45, 5.084, 0.564276, -0.825586
 UNION ALL SELECT 987604317, 4584.27, -6346.46, 119.33, 1.201, 0.565009, 0.825085
 UNION ALL SELECT 987604318, 4500.75, -6362.18, 126.56, 3.601, 0.973747, -0.227635
 UNION ALL SELECT 987604319, 4534.90, -6364.21, 127.15, 6.001, 0.140680, -0.990055
 UNION ALL SELECT 987604320, 4471.33, -6385.00, 124.66, 2.118, 0.871793, 0.489874
 UNION ALL SELECT 987604321, 4516.64, -6397.17, 126.62, 4.518, 0.772483, -0.635036
 UNION ALL SELECT 987604322, 4579.19, -6400.72, 120.79, 0.635, 0.311963, 0.950094
 UNION ALL SELECT 987604323, 4427.04, -6416.44, 125.95, 3.035, 0.998567, 0.053512
 UNION ALL SELECT 987604324, 4540.31, -6432.66, 113.83, 5.435, 0.411714, -0.911313
 UNION ALL SELECT 987604325, 4459.84, -6447.87, 140.23, 1.551, 0.700192, 0.713955
 UNION ALL SELECT 987604326, 4479.11, -6473.23, 126.04, 3.951, 0.919154, -0.393899
 UNION ALL SELECT 987604327, 4537.94, -6473.74, 106.93, 0.068, 0.034067, 0.999420
) v
 WHERE EXISTS (SELECT 1 FROM gameobject_template t WHERE t.entry = 507746 AND t.type = 3 AND t.Data1 = 507746)
   AND EXISTS (SELECT 1 FROM gameobject_loot_template l WHERE l.Entry = 507746 AND l.Item = 235470)
   AND (SELECT COUNT(*) FROM gameobject g WHERE g.id = 507746) = 1
   AND NOT EXISTS (SELECT 1 FROM gameobject g WHERE g.guid BETWEEN 987604301 AND 987604399);
