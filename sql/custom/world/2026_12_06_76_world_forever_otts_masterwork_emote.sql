-- Ott's Masterwork 95125 (row 594, otts-1206 r2): the forging list's first row (2026_11_29_08) set emote state 613, which the
-- client's Emotes table does not have ("uses non-existent Emote entry 613, skipped" in DBErrors), so Ott never hammered. 233 is
-- the working state the world's blacksmiths use at their anvils. Safe to run again.
UPDATE `smart_scripts` SET `action_param1`=233, `comment`='Ott - Forging - Work at the anvil'
    WHERE `entryorguid`=353900 AND `source_type`=9 AND `id`=0;
