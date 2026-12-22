-- Field of Honor: Week 3 (96914, 2026_12_01_90) wrote the live reputation caps (7) into RewardFactionID1-5 instead of
-- RewardFactionCapIn1-5. It gave no reputation (the values are 0), but the quest named faction 7 five times. Now it matches
-- Weeks 1, 2, 4 and 5: no reward factions, caps 7 (EG Link quest record, Efficient Games, CC BY 4.0). Safe to run again.
UPDATE `quest_template` SET `RewardFactionID1`=0,`RewardFactionID2`=0,`RewardFactionID3`=0,`RewardFactionID4`=0,`RewardFactionID5`=0,
    `RewardFactionCapIn1`=7,`RewardFactionCapIn2`=7,`RewardFactionCapIn3`=7,`RewardFactionCapIn4`=7,`RewardFactionCapIn5`=7
WHERE `ID`=96914 AND `RewardFactionID1`=7 AND `RewardFactionValue1`=0;
