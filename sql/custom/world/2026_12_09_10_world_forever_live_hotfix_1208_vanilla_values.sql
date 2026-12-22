-- Forever live hotfix of 8 Dec 2026 (push 114672, hotfixes 2026_12_09_10) raised these effects by about 25%. Their vanilla
-- classic_spell_value rows override the client amounts below spell id 1000000, so the new amounts never reached the game. Every one is
-- now within 30% of vanilla or stronger, so the rows go (rule of 3 Nov: live wins). Safe to run again.
DELETE FROM `classic_spell_value` WHERE (`spell_id`,`effect_index`) IN ((5720,0),(5723,0),(6262,0),(6263,0),(8070,0),(11657,0),(11732,0),(13234,0),(15229,0),(15388,0),(15700,0),(15701,0),(15701,1),(18805,1),(18957,0),(19199,0),(21955,0),(21955,1),(23064,1),(23468,0),(23469,0),(23470,0),(23471,0),(23472,0),(23473,0),(23474,0),(23475,0),(23476,0),(23477,0),(23506,0),(23991,0),(25746,0),(25747,0),(25750,0),(29432,0));
