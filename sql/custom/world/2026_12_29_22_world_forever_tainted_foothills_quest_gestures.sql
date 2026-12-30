-- WoW Forever: the quest givers of the Tainted Foothills quests talk with their live gestures. We had none for them.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619. No existing text changes.
-- Safe to run again.
DELETE FROM `quest_details` WHERE `ID` IN (91770,92959,95319,95378,95379,95380,95766,96262);
INSERT INTO `quest_details` (`ID`, `Emote1`, `Emote2`, `EmoteDelay1`, `EmoteDelay2`, `VerifiedBuild`) VALUES
(91770, 28, 1, 300, 300, 71619),
(92959, 1, 0, 3000, 0, 71619),
(95319, 1, 0, 3000, 0, 71619),
(95378, 1, 0, 0, 0, 71619),
(95379, 1, 0, 3000, 0, 71619),
(95380, 1, 0, 3000, 0, 71619),
(95766, 1, 0, 3000, 0, 71619),
(96262, 1, 0, 0, 0, 71619);

UPDATE `quest_offer_reward` SET `Emote1`=1, `EmoteDelay1`=300 WHERE `ID`=91770;
UPDATE `quest_offer_reward` SET `Emote1`=1, `EmoteDelay1`=1000 WHERE `ID` IN (95317,95318,95319,95380);
UPDATE `quest_offer_reward` SET `Emote1`=1, `EmoteDelay1`=3000 WHERE `ID`=95766;

UPDATE `quest_request_items` SET `EmoteOnComplete`=1, `EmoteOnCompleteDelay`=1000 WHERE `ID` IN (95317,95319,95380);

-- The Dying Ancients 92959: we had no text while the quest is not done yet.
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `EmoteDelay1`, `RewardText`, `VerifiedBuild`) VALUES
(92959, 1, 1000, 'I hope... that you saw something beautiful spring from this terrible violence.$B$B'
    'Soon I, too, will return to the earth... but new blossoms will carry forward a future... for the mountain.', 71619)
ON DUPLICATE KEY UPDATE `Emote1`=1, `EmoteDelay1`=1000;
DELETE FROM `quest_request_items` WHERE `ID`=92959;
INSERT INTO `quest_request_items` (`ID`, `EmoteOnIncomplete`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`) VALUES
(92959, 1, 1000, 'The pain of the fel energy that courses through me is nothing compared to the sorrow of watching my friends suffer.', 71619);
