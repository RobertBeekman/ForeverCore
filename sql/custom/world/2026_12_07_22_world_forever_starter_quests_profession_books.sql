-- Starter quests that reward a profession book of choice on live: Mining for Dummies 247840, Wild Harvest 247841, Pelt Collecting
-- for Beginners 247846 (Wowhead WoW Forever, the books' "Reward from" list, 12-07). Galgar's Cactus Apple Surprise 4402 and Rascally
-- Rodents 91743 already have them (2026_11_12_14); these five had no choice at all: Coldridge Valley Mail Delivery 234, The Woodland
-- Protector 458, A Humble Task 752, Marla's Last Wish 6395, Harvesting Windstones 93552.
-- Reported by stygma (Discord 12-07). Only quests that still offer no choice item are changed. Safe to run again.
UPDATE `quest_template` SET `RewardChoiceItemID1`=247840, `RewardChoiceItemQuantity1`=1, `RewardChoiceItemID2`=247841, `RewardChoiceItemQuantity2`=1,
    `RewardChoiceItemID3`=247846, `RewardChoiceItemQuantity3`=1
 WHERE `ID` IN (234, 458, 752, 6395, 93552) AND `RewardChoiceItemID1`=0 AND `RewardChoiceItemID2`=0 AND `RewardChoiceItemID3`=0;
