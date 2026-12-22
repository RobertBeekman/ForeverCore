-- The Binding (65597, 65603, 65604), Discord VempirE: the Summoned Incubus (185335) never turned hostile, so it could not be subdued.
-- Its "Create Timed Event 1" row had initial min 4000 and max 0. SmartAI drops a row whose max is below its min at load,
-- so timed event 1 (set faction 14 + attack the summoner) never ran. Make it a fixed 4 seconds.
UPDATE `smart_scripts` SET `action_param3` = 4000 WHERE `entryorguid` = 185335 AND `source_type` = 0 AND `id` = 2 AND `action_type` = 67;
