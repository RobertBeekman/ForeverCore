-- The Hunter's Path (level 10 hunter quests at the class trainers) only points a hunter to the pet trainer of their race: on the live
-- client each one's next quest is that race's Taming the Beast (EG Link wowf 71139, CC BY 4.0): Tauren 6065-6067 -> 6061, Orc/Troll
-- 6068-6070 -> 6062, Night Elf 6071/6073/6721/6722 -> 6063, Dwarf 6074-6076 -> 6064. Our rows had no breadcrumb mark, so a hunter
-- who had already tamed their pets was still offered the lead-in at every trainer (Mansen, Discord 12-07: a Stormwind hunter
-- trainer). With the mark the lead-in shows only while its Taming the Beast can still be taken (Player::SatisfyQuestBreadcrumbQuest).
-- Also Elayaa Easewind's Taming the Beast 94007 (Valanaar): live race mask 12884901888, ours 0 (every race).
-- Each change applies only while the old value is still there. Safe to run again.
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId`=6061 WHERE `BreadcrumbForQuestId`=0 AND `ID` IN (6065,6066,6067);
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId`=6062 WHERE `BreadcrumbForQuestId`=0 AND `ID` IN (6068,6069,6070);
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId`=6063 WHERE `BreadcrumbForQuestId`=0 AND `ID` IN (6071,6073,6721,6722);
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId`=6064 WHERE `BreadcrumbForQuestId`=0 AND `ID` IN (6074,6075,6076);
UPDATE `quest_template` SET `AllowableRaces`=12884901888 WHERE `AllowableRaces`=0 AND `ID`=94007;
