-- Found while checking the af190 DBErrors (2026-12-06): quest 25873 "Horn of the Traitor" asks for item 56139, which the WoW Forever
-- client does not have (not in its Item data). 25873 is a later-expansion quest that is not in WoW Forever (not in Questie's Forever data, no quest giver or taker in our
-- world), left over from the base world database. It is taken out with its texts and map areas. Safe to run again.
DELETE FROM `quest_objectives_locale` WHERE `QuestId` = 25873;
DELETE FROM `quest_objectives` WHERE `QuestID` = 25873;
DELETE FROM `quest_offer_reward` WHERE `ID` = 25873;
DELETE FROM `quest_request_items` WHERE `ID` = 25873;
DELETE FROM `quest_poi_points` WHERE `QuestID` = 25873;
DELETE FROM `quest_poi` WHERE `QuestID` = 25873;
DELETE FROM `quest_template_locale` WHERE `ID` = 25873;
DELETE FROM `quest_template` WHERE `ID` = 25873;
