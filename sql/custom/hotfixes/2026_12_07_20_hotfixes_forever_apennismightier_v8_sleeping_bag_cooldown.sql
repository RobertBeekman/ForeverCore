-- Community quest fixes V8 by apennismightier (tool version 2026-12-06-v8p), his block 3, taken as given with his credit. The world
-- part is world 2026_12_07_20. His ids are kept (item_effect 181192, hotfix_data 98760105 / UniqueId 987600105) so his tool sees the
-- rows as his.

-- 3. Cozy Sleeping Bag (item 211527): the button looks ready, but the bag answers "not ready". Not yet tested in game.
--    THIS ONE IS A WORKAROUND: the server and the game disagree about a cooldown.
--    The bag's spell, Unroll Bag (429961), has a cooldown of one hour. The bag's item effect (181192) carries
--    that hour as a "category cooldown" but names no category, and leaves the item's own cooldown empty (-1).
--    The server turns that into a one hour cooldown and refuses the bag until it is over (seen in a test
--    character's saved cooldowns). The game finds no category and no cooldown of the item's own, so it shows
--    the bag as ready the whole time. It is the only item in the game's data that stores an hour this way.
--    Workaround: a correction that writes the same hour into the effect's own cooldown, so the game counts it
--    down too. The server's cooldown stays one hour. Everything else in the row is copied from the game's own
--    data. Skipped when the server already has a correction of its own for this effect.
--    After applying: restart the server, then start the game again.
INSERT INTO item_effect
 (ID, LegacySlotIndex, TriggerType, Charges, CoolDownMSec, CategoryCoolDownMSec, SpellCategoryID, SpellID, ChrSpecializationID, PlayerConditionID, VerifiedBuild)
SELECT v.* FROM (
 SELECT 181192 AS ID, 0 AS LegacySlotIndex, 0 AS TriggerType, 0 AS Charges, 3600000 AS CoolDownMSec, 3600000 AS CategoryCoolDownMSec,
        0 AS SpellCategoryID, 429961 AS SpellID, 0 AS ChrSpecializationID, 0 AS PlayerConditionID, 20261205 AS VerifiedBuild
) v
 WHERE NOT EXISTS (SELECT 1 FROM item_effect e WHERE e.ID = 181192)
   AND NOT EXISTS (SELECT 1 FROM hotfix_data h WHERE h.TableHash = 1073915313 AND h.RecordId = 181192);
INSERT INTO hotfix_data (Id, UniqueId, TableHash, RecordId, Status, VerifiedBuild)
SELECT v.* FROM (
 SELECT 98760105 AS Id, 987600105 AS UniqueId, 1073915313 AS TableHash, 181192 AS RecordId, 1 AS Status, 69497 AS VerifiedBuild
) v
 WHERE EXISTS (SELECT 1 FROM item_effect e WHERE e.ID = v.RecordId AND e.VerifiedBuild = 20261205)
   AND NOT EXISTS (SELECT 1 FROM hotfix_data h WHERE h.Id = 98760105 OR h.UniqueId = 987600105 OR (h.TableHash = 1073915313 AND h.RecordId = 181192));
