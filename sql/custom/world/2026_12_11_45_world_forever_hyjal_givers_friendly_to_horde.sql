-- WoW Forever: five Mount Hyjal quest givers had faction 12 (Stormwind), so they attacked Horde players and offered them nothing.
-- Live players of the Horde hand in their quests (EG Link turn-ins: Ketharas 256222 93759/95611/95568/95569/96796/96930/90487/
-- 90647/92171, Shalla'kal 255683 93615, Eluneth 264089 90865, Galvinquam Leafsyre 267109 96991, Jereman 267158 96939/96964/96978),
-- so they are friendly to both sides: faction 35 like the other Hyjal givers of quests for every race. Turn-in records: Data from
-- Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Source:
-- github.com/JIVESCORP/eg-link-output-wowf turn_ins. Safe to run again.
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (256222,255683,264089,267109,267158);
