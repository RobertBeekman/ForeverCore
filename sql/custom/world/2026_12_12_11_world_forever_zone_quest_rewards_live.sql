-- Levelling quest rewards that differ from live WoW Forever (zone quest sweep part 2, 11 Dec 2026).
-- Source: Efficient Games EG Link (https://efficient.games, CC BY 4.0): quests.enUS rewards (the server's own quest answer)
-- and turn_ins (what a live hand-in paid). Safe to run twice.

-- Operation: Death to Angerforge 4132: live offers a choice of 12059 or 270126 (WoW Forever item); ours gave 12059 always.
UPDATE `quest_template` SET `RewardItem1`=0, `RewardAmount1`=0,
  `RewardChoiceItemID1`=12059, `RewardChoiceItemQuantity1`=1, `RewardChoiceItemID2`=270126, `RewardChoiceItemQuantity2`=1
 WHERE `ID`=4132 AND `RewardItem1`=12059 AND `RewardChoiceItemID1`=0;

-- The Old Ways 2756 (blacksmithing, Orgrimmar): live hands over the plans item 7994 (a live hand-in got it); ours taught the
-- recipe straight away with spell 11132.
UPDATE `quest_template` SET `RewardItem1`=7994, `RewardAmount1`=1, `RewardSpell`=0 WHERE `ID`=2756 AND `RewardSpell`=11132 AND `RewardItem1`=0;

-- A Moon-Kissed Blade 95036: live gives reputation with 68 (Undercity) and 2787; ours had 1135, a faction the client does
-- not have, so the second gain went nowhere. Amount kept (+100, as the live hand-in).
UPDATE `quest_template` SET `RewardFactionID2`=2787 WHERE `ID`=95036 AND `RewardFactionID2`=1135;

-- Ironforge reputation on the three Explorers' League study quests (live hand-ins by a human: +150, +150, +10). Ours gave none.
-- Amounts are the live hand-ins as overrides (reputation x 100), like 2026_11_03_00.
UPDATE `quest_template` SET `RewardFactionID1`=47, `RewardFactionOverride1`=15000 WHERE `ID`=98216 AND `RewardFactionID1`=0;
UPDATE `quest_template` SET `RewardFactionID1`=47, `RewardFactionOverride1`=15000 WHERE `ID`=98310 AND `RewardFactionID1`=0;
UPDATE `quest_template` SET `RewardFactionID1`=47, `RewardFactionOverride1`=1000 WHERE `ID`=98313 AND `RewardFactionID1`=0;
