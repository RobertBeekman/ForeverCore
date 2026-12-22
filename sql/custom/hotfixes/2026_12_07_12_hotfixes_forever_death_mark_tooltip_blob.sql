-- Forever: SpellDescriptionVariables 1021 (Death Mark tooltip, $coup x1.5) from live push 114623 (DBCache 71309).
-- The server has no store or hotfix table for SpellDescriptionVariables, so the record goes to hotfix_blob and is sent to clients as is.
-- Its hotfix_data row (2115167) is in 2026_12_07_11.
DELETE FROM `hotfix_blob` WHERE `locale`='enUS' AND (`TableHash`,`RecordId`) IN ((1019780096,1021));
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(1019780096,1021,'enUS',0x24726174696f3d247b31327d0d0a246d617841503d247b302e30347d0d0a2461747461636b503d247b282828244d572b246d77292d28244d57422b246d776229292a37292f244d57537d0d0a24636f75703d243f7331343136325b247b2824313431363273312f3130302b31292a312e357d5d5b247b312e357d5d00,71309);
