-- WoW Forever: Felflick 263757 (Tainted Foothills) gets his live talk. He only showed a one line greeting with no options.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619 (menus 43120-43124, 43157, 43158).
-- Live: "Why are you in a cage?" is always there. The question about the experimental houses only shows after Crystalline
-- Collection (95319) is rewarded: it was missing before the turn-in and there right after it.
-- Menu 90263757 (iron key, A Revenge Now Bitter 96322) stays. The capture ends before 96322, so 43124 is used while the player
-- does not have 96322 yet, and 90263757 from then on. The texts are in hotfixes 2026_12_29_20. Safe to run again.
DELETE FROM `npc_text` WHERE `ID` IN (10043120,10043121,10043122,10043123,10043124,10043157,10043158);
INSERT INTO `npc_text` (`ID`, `Probability0`, `BroadcastTextID0`, `VerifiedBuild`) VALUES
(10043120, 1, 314437, 71619),
(10043121, 1, 314438, 71619),
(10043122, 1, 314435, 71619),
(10043123, 1, 314436, 71619),
(10043124, 1, 314430, 71619),
(10043157, 1, 314590, 71619),
(10043158, 1, 314592, 71619);

DELETE FROM `gossip_menu` WHERE `MenuID` IN (43120,43121,43122,43123,43124,43157,43158);
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES
(43120, 10043120, 71619),
(43121, 10043121, 71619),
(43122, 10043122, 71619),
(43123, 10043123, 71619),
(43124, 10043124, 71619),
(43157, 10043157, 71619),
(43158, 10043158, 71619);

DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (43120,43121,43122,43123,43124,43157,43158);
INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `ActionMenuID`, `VerifiedBuild`) VALUES
(43120, 139875, 0, 0, 'I want to ask another question.', 43124, 71619),
(43121, 139877, 0, 0, 'I want to ask another question.', 43124, 71619),
(43122, 139876, 0, 0, 'I want to ask another question.', 43124, 71619),
(43123, 139874, 0, 0, 'I want to ask another question.', 43124, 71619),
(43124, 139700, 0, 0, 'I want to know more about the Ashen Reign''s experimental houses.', 43157, 71619),
(43124, 139701, 1, 0, 'Why are you in a cage? Four wards and a key seem excessive.', 43158, 71619),
(43157, 139645, 0, 0, 'What can you tell me about the Master of Vessels?', 43121, 71619),
(43157, 139646, 1, 0, 'What can you tell me about the Overseer of Slime Experiments?', 43122, 71619),
(43157, 139644, 2, 0, 'What can you tell me about the Master of Diseases?', 43120, 71619),
(43157, 139647, 3, 0, 'What can you tell me about the Leader of Alchemical Creations?', 43123, 71619);

DELETE FROM `creature_template_gossip` WHERE `CreatureID`=263757 AND `MenuID`=43124;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES (263757, 43124, 71619);

-- 47 = quest state: 1 not taken, 2 complete, 64 rewarded. 8 = quest rewarded.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND `SourceGroup`=43124;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=43124;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=14 AND `SourceGroup`=90263757 AND `SourceEntry`=90263757;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
    `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`,
    `ScriptName`, `Comment`) VALUES
(14, 43124, 10043124, 0, 0, 47, 0, 96322, 1, 0, 0, 0, 0, '', 'Felflick - main talk while A Revenge Now Bitter (96322) is not taken'),
(15, 43124, 0, 0, 0, 8, 0, 95319, 0, 0, 0, 0, 0, '', 'Felflick - houses question after Crystalline Collection (95319)'),
(14, 90263757, 90263757, 0, 0, 47, 0, 96322, 66, 0, 0, 0, 0, '', 'Felflick - greeting once 96322 is complete or rewarded');
