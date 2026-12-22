-- Stratholme: opening the Premium Grimm Tobacco box (chest 176248, event 5225) brought out TWO Ezra Grimms on dev: the world's old
-- event_scripts row for 5225 (summon 11058 after 5 s for 15 min, every time the box is opened) plus the event script of
-- 2026_12_10_31 (once per instance, not while one is alive or after he is killed). The script keeps the old row's spot; the row goes.
DELETE FROM `event_scripts` WHERE `id`=5225;
