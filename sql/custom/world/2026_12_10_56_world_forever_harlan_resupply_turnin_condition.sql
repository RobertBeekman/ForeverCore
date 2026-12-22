-- WoW Forever: Harlan Needs a Resupply (333), part 2 (Aithien, Discord 12-11; row 701). Rema Schneider's turn-in event (reward 333 ->
-- actionlist 950000010) had a 2017 TrinityCore condition "only if Corbett Schneider is not nearby" (1433 within 100 yd, negated),
-- written when Corbett was only ever summoned by that script. Since 2026_12_01_46 Corbett stands at the shop door (live capture),
-- 5 yd from Rema, so the turn-in did nothing while he was there, and when he was away on his errand (or despawned) the old summon
-- made a second Corbett whose own spawn script repeated the lines. With 2026_12_10_55 (no summon) the turn-in now always plays
-- one exchange: Rema's line, then the Corbett at the door (within 15 yd) answers.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=1428 AND `SourceId`=0
  AND `ConditionTypeOrReference`=29 AND `ConditionValue1`=1433 AND `NegativeCondition`=1;
