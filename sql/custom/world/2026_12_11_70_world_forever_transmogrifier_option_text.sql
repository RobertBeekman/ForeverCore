-- Transmogrifier menu 44189 (Spellweaver Thaldris 270513, Fyrenz Vishonar 270581, Mon'ye 270582): the English option text as
-- live shows it. 2026_12_04_30 guessed the English from the Russian capture; EG Link (CC BY 4.0, Efficient Games) npcs for
-- 1.60.1.70790-71309 has option 141522 as "I'd like to change the appearance of my equipment." on Mon'ye and Fyrenz Vishonar.
UPDATE `gossip_menu_option` SET `OptionText`='I''d like to change the appearance of my equipment.' WHERE `MenuID`=44189 AND `OptionID`=0;
