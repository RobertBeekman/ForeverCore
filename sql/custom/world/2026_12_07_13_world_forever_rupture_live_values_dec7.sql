-- WoW Forever: Rupture +18% in the 7 December 2026 hotfixes (live push 114623, hotfixes 2026_12_07_11). Its vanilla (VMaNGOS) value
-- rows still stand in for the client numbers, so the buff can't reach the server while they stay. With the new numbers Forever is
-- 67-75% of vanilla a tick (rank 1-6: vanilla mean 8/12/18/27/37/60, Forever now 6/8/13/19/26/41), on the line of the 30% rule of
-- 2026_11_03_40. Dropping them makes Rupture match live (weaker than vanilla). Kept separate so it can be left out: Karrz's call.
-- Safe to run again.
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN ((1943,0),(8639,0),(8640,0),(11273,0),(11274,0),(11275,0));
