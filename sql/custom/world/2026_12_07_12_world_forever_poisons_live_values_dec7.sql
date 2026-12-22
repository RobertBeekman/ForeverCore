-- WoW Forever: the 7 December 2026 hotfixes raised Deadly Poison (+35%) and Instant Poison (+20%) (live push 114623, hotfixes
-- 2026_12_07_11). Their vanilla (VMaNGOS) value rows still stood in for the client numbers (they were kept on 3 Nov because Forever's were
-- 30%+ lower), so the buff never reached the server. With the new numbers Forever is 80-95% of vanilla, inside the rule of
-- 2026_11_03_40 (use Forever's number when within 30% of vanilla or stronger), and live is the goal: the rows go, the client values apply.
--   Deadly Poison 2818/2819/11353/11354/25349 a tick: vanilla mean 9/13/20/27/34, Forever now 8/12/19/24/31.
--   Instant Poison 8680/8685/8689/11335/11336/11337: vanilla mean 22/34/50/76/105/130, Forever now 18/28/40/61/85/106.
-- The attack power shares stay ours (classic_rogue_abilities.cpp). Safe to run again.
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN ((2818,0),(2819,0),(11353,0),(11354,0),(25349,0),
(8680,0),(8685,0),(8689,0),(11335,0),(11336,0),(11337,0));
