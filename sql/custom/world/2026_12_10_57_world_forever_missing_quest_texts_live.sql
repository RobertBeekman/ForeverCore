-- Quest texts the live client shows that we were missing: the hand-in window (RewardText) for 22 quests and the
-- "progress" window (CompletionText) for 27 quests. Texts as seen on the live realm, from EG Link (CC BY) build 71139
-- texts.enUS.json; line breaks written as $B. Only quests that had no text are touched. Safe to run more than once.
-- Player report: Slimy Menace 99128, A Man About a Murloc 99129, Bottles and Baubles 99143 had no texts.

INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES
(83934,'Hey! That''s great! $B$BIf you find anymore of our coin, come see me. We''ve got a great selection of goods and we''d be happy to barter!',71139),
(86612,'Fascinating! This gem has absorbed some measure of the fel power contained in the cursed waters flowing down into Felwood. More research is needed, but perhaps I can coax... something... from it. If it was a sacred artifact that predated the war, it may have power of its own, and combined with the demon-taint, it shows promise.$B$BWell done, $c!',71139),
(94466,'These''ll do fine, $N.$B$BFire ain''t just fury and ruin--mark me words. It''s life, it''s forge, it''s the breath o'' creation. All things are bound in balance. One force tempers the other, gives it meaning. Without shadow, light''s but a glare. Without flame, stone''s but cold memory.$B$BMasterin'' magic means knowin'' when to blend, not just burn. That''s true wisdom, lad.',71139),
(94467,'A white hot flame ignites within the bowl as you place the ember within. You can feel the magical effects of the sapta coursing through your body and the fire dances rhythmically before you.$B$BYou place the top of the torch within the basin, and it immediately catches on fire. The smoke seems to drift towards the peak of the looming mountain.',71139),
(94468,'By Madoran''s beard, yer spirit burns brighter than any torch I''ve laid eyes on, $N--and that''s somethin'' to be proud of.$B$BKeep walkin'' this path, and the elements''ll bend to yer will. Our kin will come to ye for wisdom and guidance. So let me be the first to offer me hearty congratulations--and present ye with yer newest totem. Ye''ve earned it, flameborn.',71139),
(94843,'Nothing like a hard day''s work, eh $N? Good on you for helping out.',71139),
(94861,'That damn kid...$B$BEven if he is a knucklehead, Curly''s a good worker. Hopefully he heals up fine and learns some sense. Things could''ve gone a lot worse if you hadn''t been there. Thanks for looking out for him.',71139),
(95511,'Excellent, $N. I can see in your eyes that you have made a choice.$B$BI am so happy to be able to provide you with one of our sabers. I must say the one you have picked seems fond of you already. I hope you will take good care of it, and it of you.$B$BMay you both go into the world with Elune''s blessing.',71139),
(96337,'<You find a chest filled with documents, maps, and other materials. You see the insignias of Stormwind, Gilneas, Lordaeron, and other official-looking seals you aren''t familiar with.$B$BMost of the contents of these documents make little sense to you. You see a map of a place called Kalidar, a blurry painting of what appears to be a female ogre, and a partially-burned survey report labeled ''A. Crater; Kalimdor''.$B$BIt doesn''t make much sense to you, but these might be worth something to someone, maybe?>',71139),
(96605,'So now that we''ve learned the basics, why don''t you go and learn a tradeskill from the trainers in the village nearby. They will also teach you how to create a camp fixture suitable to your new profession.',71139),
(96659,'Chief Hawkwind sent you? I told him back then I needed no compensation, but it seems he hasn''t listened. Thank you, $c.$B$BHey, you''ve got the look of an adventurer yourself. How would you like to learn about camping?',71139),
(97074,'Greetings, $c! I''m happy to see you''ve completed your training with Jartsam. I''m glad he sent you my way!',71139),
(97961,'There you have it, you can now craft your very own Rallying Banner. Most folk don''t care much for camps being set up in the center of town, so you''ll need to head into the wilderness if you want to test it out.$B$BOh, and just remember, no camp is complete without a campfire. You''ll need one of those before you start up your camp. Most cooks can teach you to make a fire. If you haven''t already, you might want to check in with someone who can train you in the culinary arts to learn the basics.',71139),
(98208,'It has survived! Oh, Elune be praised!$B$BA thousand thanks, $N. If you are willing, I do have one more favor to ask of you...',71139),
(98424,'Ah, this is most valuable knowledge. I thank you for your efforts.$B$B<Morin looks through the notes.>$B$BIt seems our next move is clear.',71139),
(98427,'All of Bloodhoof Village is in your debt this day. May the Earth Mother''s grace stay with you always.',71139),
(98476,'Your service is much appreciated, child. Go with the Earth Mother''s blessing.',71139),
(99128,'I can hear their warbling from here--it''ll be in my nightmares. Well, that should slow them down--although I have no doubt that they''ll make up those numbers quickly.',71139),
(99129,'I''ve been warning the guards about the murlocs. They won''t listen.$B$BI have a few ideas on how to get back at those critters. I''ll need your help getting what I need for it though.',71139),
(99130,'Give me just a minute...$B$BIt''s pretty simple bait, but as long as nobody''s pet gets into it, it should be safe. Just tell Jason not to eat any of it.',71139),
(99131,'Poisoned bait? As long as the fish aren''t going to eat it, that should work. I''ll visit Remy later to pick it up.',71139),
(99143,'An interesting collection. These should work well enough!$B$BHere''s some of my own older supplies. It should help anyone trying to get their footing in fishing.',71139)
ON DUPLICATE KEY UPDATE `RewardText` = VALUES(`RewardText`), `VerifiedBuild` = VALUES(`VerifiedBuild`);

INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES
(86612,'What is that?',71139),
(94466,'Aye, I''ve near all I need for the fire sapta, $N--just missin'' the fire tar and the seer''s pouch. The tar''s carried by Tunnel Rat Geomancers in the kobold caves up north. The pouch ye''ll need to wrest from a Stonesplinter seer in the southern hills. These ingredients are bound to flame, as all true saptas must be. Their elemental ties make our craft strong.',71139),
(94467,'The brazier stands about a third your height, with charred inscriptions along its smooth metal rails. The metal shows no signs of wear from the weather, and the bowl seated at the top of it feels cool to the touch. $B$BBlackrock Mountain looms in the distance, in clear view to honor from this sacred place.',71139),
(94468,'Aye, $N? What do ye have there?',71139),
(94679,'Is that vermin dead yet?',71139),
(94843,'We grow ''em up, cut ''em down, and grow ''em back up again. It''s a beautiful cycle.',71139),
(95120,'I got a lot on my plate, $r, make it quick.',71139),
(95214,'I hope you''ve got good news for me?',71139),
(95288,'How''s trainin'' comin''? It''s just slittin'' a few throats. I got high hopes for ya, kid.',71139),
(95511,'Have you made your choice? These sabers are of the highest quality and have been bred in Darnassus for generations.$B$BYou will not find a more loyal companion.',71139),
(95912,'The orc threat seems unending, and our soldiers'' resolve is flagging. If we don''t do something about their leadership soon, I fear this fight will be over before it begins.',71139),
(95913,'<Tessa doesn''t look up as she desperately tries to get her crying baby to sleep.>$B$BShh, shh. The nice, strong $c is going to help us while daddy''s out.',71139),
(95991,'Ye get a good look at ''em? Seems to stalk the rivers all along these parts!',71139),
(96332,'Blood and thunder!',71139),
(96334,'What is this, $c?',71139),
(96335,'What do you say we cut the chit-chat and focus on getting me out of here!',71139),
(96337,'<You find a small, gold chest buried in a shallow hole in the ground. Whatever this contains, it isn''t large.>',71139),
(96659,'Are you here to learn about camping in the wilderness?',71139),
(97530,'I can understand why some flashy metal might work to distract one of those oafs, everything they craft is mediogre.',71139),
(98071,'Lookin'' ta try a new ale?',71139),
(98208,'Have you been to the wreckage? It is a most somber sight.',71139),
(98424,'What is it you bring me, $c?',71139),
(98427,'Has the shredder been stopped, $N?',71139),
(98477,'This disturbance of magic has the elders of the Earthen Ring very concerned. Who knows what else could be affected? Time? Reality? Our understanding of these forces is poor. These motes appear to be drawn to powerful practitioners of magic, and are certainly related to this change. It''s our hope that we can learn more from them.$B$BAny help you provide will earn you the gratitude and esteem of the Earthen Ring.',71139),
(99108,'There is no teacher quite like the sharp end of your adversary pointed at your heart.',71139),
(99130,'Find everything?',71139),
(99143,'What did you find? Anything interesting?',71139)
ON DUPLICATE KEY UPDATE `CompletionText` = VALUES(`CompletionText`), `VerifiedBuild` = VALUES(`VerifiedBuild`);

-- A Man About a Murloc 99129 is handed in to Remy "Two Times" 241 only (live hand-in text is his). The Stormwind Guard 1423
-- turn-in and its quest flag came from a Questie trace (2026_11_12_15) and made every Goldshire guard offer the hand-in.
DELETE FROM `creature_questender` WHERE `id` = 1423 AND `quest` = 99129;
UPDATE `creature_template` SET `npcflag` = `npcflag` & ~2 WHERE `entry` = 1423 AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 1423) AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 1423);

-- Bottles and Baubles 99143 is given by Lee Brown 1651 on live ("return to me", he takes it back); Jason Mathers 383 is not a giver.
DELETE FROM `creature_queststarter` WHERE `id` = 383 AND `quest` = 99143;
