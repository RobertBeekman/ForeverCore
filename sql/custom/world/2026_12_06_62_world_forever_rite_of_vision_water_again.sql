-- Rite of Vision 772 asks for Water of the Seers 4823 at the hand-in again (Discord, elsolotoro, 2026-12-06). This is the same
-- fault 2026_11_17_50 fixed: the water is the quest's own start item, drinking it at the fire summons the vision and uses it up,
-- so a "carry 1 Water of the Seers" objective can never be met after doing what the quest says. The Everlake quest objective part
-- of 0.1.41 (2026_11_29_50, "missing quest objectives") adds rows that are absent, and our earlier removal made this one look
-- absent, so it came back (as optional and quest-bound, which the 1.60 client still shows as an item to hand in). It is removed again;
-- it was the only objective that part re-added after we had taken it out on purpose. Players who are stuck: abandon the quest and
-- take it again from Zarlman Two-Moons. Safe to run again.
DELETE FROM `quest_objectives` WHERE `ID` = 480587 AND `QuestID` = 772;
