-- Bug 653: the Dog Whistle's Tracking Hound (6867) fights for its owner instead of running off to pull everything near.
-- C++ AI npc_pet_gen_tracking_hound (src/server/scripts/Pet/pet_generic.cpp) makes it defensive once summoned.
UPDATE `creature_template` SET `ScriptName`='npc_pet_gen_tracking_hound' WHERE `entry`=6867;
