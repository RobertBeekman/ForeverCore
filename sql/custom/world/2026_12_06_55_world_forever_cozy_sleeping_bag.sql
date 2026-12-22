-- The Cozy Sleeping Bag 211527 follows its owner around and fights (Discord bug-reports, 2026-12-06). The item's spell 429961
-- makes a rested area (area trigger 30821) and summons the bag, creature 214589, with SummonProperties 61 (ally, title Guardian),
-- so the core makes it a guardian: it follows the player and is set to aggressive (Guardian::InitStats). Our template gave the
-- bag none of the flags an object like this needs, so nothing kept it on the ground where it was put down.
-- Now it is rooted where it is placed (Sessile), passive (Ignore Combat), and neither players nor creatures can fight it or be
-- fought by it (ImmunePC, ImmuneNPC). Not sniffed: these are the flags that make a summoned guardian behave as a placed object.
-- Safe to run again.
UPDATE `creature_template_difficulty` SET `StaticFlags1` = `StaticFlags1` | 0x00000100 | 0x00000020 | 0x00000040 | 0x02000000
WHERE `Entry` = 214589;
