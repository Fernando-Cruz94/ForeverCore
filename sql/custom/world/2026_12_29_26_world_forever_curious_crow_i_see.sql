-- WoW Forever: Curious Crow 257753 (Mount Hyjal), the option "I see." closed the window. On live it goes back to her first page.
-- Reported by Fernando Cruz. Source: own sniff of the live realm, build 71619 (option 138949 of menu 42629 answers with menu 42623).
-- Safe to run again.
UPDATE `gossip_menu_option` SET `ActionMenuID`=42623 WHERE `MenuID`=42629 AND `GossipOptionID`=138949;
