-- WoW Forever: the Crystallized Fel-Slime 637622 (Crystalline Collection 95319) was more than three times too big, and players
-- without the quest could click it.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619: scale 0.3 and flag 4 (only usable when the quest
-- needs it) on every one seen. The Pristine Crystallized Fel-Slime 652442 has flag 4 too, and its scale 1 is already right.
-- Safe to run again.
UPDATE `gameobject_template` SET `size`=0.3 WHERE `entry`=637622;
INSERT INTO `gameobject_template_addon` (`entry`, `flags`) VALUES (637622, 4), (652442, 4) ON DUPLICATE KEY UPDATE `flags`=`flags`|4;
