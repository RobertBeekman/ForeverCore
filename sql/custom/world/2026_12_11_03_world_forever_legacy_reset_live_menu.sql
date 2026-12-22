-- Classic 1.60 Legacy reset as on the official realm (issue #557; ForeverCore PR #556 by D4rd0, 2026_12_11_02 adds the option).
-- Live: the class trainer's first window has "I wish to unlearn my class or legacy talents." (broadcast 8271, hotfixes
-- 2026_12_11_01), which opens the unlearn window (menu 4461) with "Yes. I would like to unlearn my class talents." (8262) and
-- "Yes. I would like to unlearn my legacy talents."; the second asks "Do you want to unlearn all of your legacy perks?" in a gold
-- box, 10 gold the first time and 20 gold the second (Player::GetNextClassicLegacyResetCost puts this character's price in the box).
-- Safe to run again.

-- 1. our own option from 2026_12_08_31 ("I wish to reset my Legacy.", GossipOptionID 2100000000 + menu) goes
DELETE FROM `gossip_menu_option` WHERE `GossipOptionID` BETWEEN 2100000000 AND 2109999999;

-- 2. the class trainers' unlearn option opens the unlearn window (Player::OnGossipSelect: a talent option with ActionMenuID only
--    opens the menu) with the live text. Options that already point at 4461, and class trainer talent options that reset at once.
UPDATE `gossip_menu_option` SET `OptionNpc` = 11, `ActionMenuID` = 4461, `OptionText` = 'I wish to unlearn my class or legacy talents.', `OptionBroadcastTextID` = 8271
WHERE `MenuID` <> 4461
  AND (`ActionMenuID` = 4461
    OR (`OptionNpc` = 11 AND `ActionMenuID` = 0 AND `MenuID` IN (SELECT g.`MenuID` FROM `creature_template_gossip` g JOIN `creature_template` t ON t.`entry` = g.`CreatureID` WHERE t.`trainer_class` > 0)));

-- 3. the unlearn window: first the class talents (talent reset), then the legacy talents (2026_12_11_02)
UPDATE `gossip_menu_option` SET `OptionNpc` = 11, `ActionMenuID` = 0, `OptionText` = 'Yes. I would like to unlearn my class talents.', `OptionBroadcastTextID` = 8262
WHERE `MenuID` = 4461 AND `OptionID` = 0;

-- 4. the Russian text of option 1 was the dual spec purchase that 2026_12_11_02 moved out; the legacy option shows the English text
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 4461 AND `OptionID` = 1;
