-- WoW Forever: six Tainted Foothills quests were offered from the start. On live each one waits for the quest before it.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619. The quest list of the NPC did not have the next
-- quest before the turn-in, and had it right after. Safe to run again.
-- Crystalline Collection after Taste of Ash
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (95319, 95318) ON DUPLICATE KEY UPDATE `PrevQuestID`=95318;
-- The Hydra's Head after Crystalline Collection
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (95378, 95319) ON DUPLICATE KEY UPDATE `PrevQuestID`=95319;
-- A Revenge So Sweet after Crystalline Collection
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (95379, 95319) ON DUPLICATE KEY UPDATE `PrevQuestID`=95319;
-- A Prolific Source after Notation, Notation, Notation
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (95380, 95317) ON DUPLICATE KEY UPDATE `PrevQuestID`=95317;
-- Prickly Pinecones after Notation, Notation, Notation
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (96262, 95317) ON DUPLICATE KEY UPDATE `PrevQuestID`=95317;
-- Fine Feathered Friend after Bark Bite
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (95766, 91770) ON DUPLICATE KEY UPDATE `PrevQuestID`=91770;
