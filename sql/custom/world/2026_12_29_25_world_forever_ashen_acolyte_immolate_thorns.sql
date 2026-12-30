-- WoW Forever: Ashen Acolyte 260422 also casts Immolate 11962 and Curse of Thorns 6909.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619.
-- 13 casts of 11962 (12 acolytes) and 3 of 6909. Most fights had neither, so they have a chance.
-- The chances and repeat times are fitted to 37 fights, most under 15 seconds. Shadow Bolt stays as it is. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=260422 AND `source_type`=0 AND `id` IN (1,2);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `event_param3`,
    `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `target_x`, `target_y`, `target_z`,
    `target_o`, `comment`) VALUES
(260422, 0, 1, 0, 0, 25, 3500, 14000, 7000, 14000, 11, 11962, 0, 0, 2, 0, 0, 0, 0, 'Ashen Acolyte - In combat - Cast Immolate'),
(260422, 0, 2, 0, 0, 10, 7000, 11000, 15000, 20000, 11, 6909, 0, 0, 2, 0, 0, 0, 0, 'Ashen Acolyte - In combat - Cast Curse of Thorns');
