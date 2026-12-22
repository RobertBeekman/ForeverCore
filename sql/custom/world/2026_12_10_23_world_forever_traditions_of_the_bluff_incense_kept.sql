-- Traditions of the Bluff 97485 (Thunder Bluff): "Incense created" (objective 476015, Prepared Incense 278078) went back to
-- 0/1 when the incense was spread, so the quest could never be handed in (Discord bug-report, MalformedPacket 2026-12-10).
-- On live the objective is quest-bound (Flags2 1, 70124 sniff): its count is the quest's own, and using the incense for the
-- next objective ("Spread incense", 476016) does not take it back. 2026_11_06_60 cleared that bit on every item objective
-- (quest-bound loot never reached the bags), so the count followed the bags again. Prepared Incense has an on-use spell,
-- and an item with an on-use spell is still created with the bit set (Player::ItemAddedQuestCheck), so the incense still
-- lands in the bags; with the bit the core keeps the count when it is used up (Player::ItemRemovedQuestCheck, same kit).
-- Only this objective. Safe to run again.
UPDATE `quest_objectives` SET `Flags2` = `Flags2` | 1 WHERE `ID` = 476015 AND `QuestID` = 97485 AND `Type` = 1 AND `ObjectID` = 278078;
