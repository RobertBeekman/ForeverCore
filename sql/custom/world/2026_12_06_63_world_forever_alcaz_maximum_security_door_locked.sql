-- Alcaz Prison: Overseer Wrex's keyring does not open the Maximum Security Door 649547 (Discord, Bayshorian, 2026-12-06).
-- The door has its lock (4295: the Overseer's Keyring 263992, or Lockpicking 250) but no gameobject_template_addon row, so it was
-- spawned without the Locked flag. The client only offers a key or Pick Lock on a door that carries that flag (open lock spell,
-- Spell::EffectOpenLock opens it); without it nothing in the client uses the keyring on it. On live the door is locked: on Karrz's
-- capture (26 Nov, alcaz-live-1127-doors-key.txt) its open changed the state and the lock flag together. Flags 34 = Locked + No
-- Despawn, as the other keyed doors have (Scarlet Monastery Chapel Door 104591, Viewing Room Door 175167). Safe to run again.
DELETE FROM `gameobject_template_addon` WHERE `entry` = 649547;
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`,`mingold`,`maxgold`,`artkit0`,`artkit1`,`artkit2`,`artkit3`,`artkit4`,`WorldEffectID`,`AIAnimKitID`) VALUES
(649547,0,34,0,0,0,0,0,0,0,0,0);
