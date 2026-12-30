-- WoW Forever: the Corrupted Tree 659742 (The Dying Ancients 92959) calls Sunderbark 248709. It did nothing, and Sunderbark
-- stood next to it all the time.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619. There was no Sunderbark at the tree. He came the
-- moment the 5 second cast on the tree ended, at the spot below, and walked to the tree.
-- The spawn 48175103 next to the tree is removed: it is this summoned one, seen in an older capture.
-- The 5 minutes he stays are our old respawn time, the capture does not show the live time. Safe to run again.
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=659742;
DELETE FROM `smart_scripts` WHERE `entryorguid`=659742 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=248709 AND `source_type`=0 AND `id` IN (3,4);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `event_param3`,
    `event_param4`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `target_x`, `target_y`, `target_z`,
    `target_o`, `comment`) VALUES
(659742, 1, 0, 0, 70, 100, 2, 0, 0, 0, 12, 248709, 1, 300000, 8, 4611.2656, -3147.9097, 997.2831, 2.1722,
    'Corrupted Tree - On use - Summon Sunderbark (The Dying Ancients 92959)'),
(248709, 0, 3, 4, 54, 100, 0, 0, 0, 0, 59, 0, 0, 0, 1, 0, 0, 0, 0, 'Sunderbark - Just summoned - Walk'),
(248709, 0, 4, 0, 61, 100, 0, 0, 0, 0, 69, 1, 0, 0, 8, 4590.133, -3127.2205, 995.8318, 0, 'Sunderbark - On link - Move to the Corrupted Tree');

DELETE FROM `creature` WHERE `guid`=48175103 AND `id`=248709;

-- The quest map marked a place 200 yards west of the tree. Live marks the tree.
DELETE FROM `quest_poi` WHERE `QuestID`=92959;
DELETE FROM `quest_poi_points` WHERE `QuestID`=92959;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`,
    `Flags`, `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`,
    `VerifiedBuild`) VALUES
(92959, 0, 0, -1, 0, 0, 1, 2482, 0, 0, 0, 0, 0, 2929770, 0, 71619),
(92959, 0, 1, 0, 475157, 268220, 1, 2482, 0, 0, 0, 0, 0, 3292621, 0, 71619),
(92959, 0, 2, 32, 0, 0, 1, 2482, 0, 0, 0, 0, 0, 2929770, 0, 71619);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(92959, 0, 0, 4351, -2780, 1103, 71619),
(92959, 1, 0, 4591, -3120, 995, 71619),
(92959, 2, 0, 4351, -2780, 1103, 71619);
