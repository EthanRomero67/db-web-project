USE Project3D63W5;
GO

INSERT INTO Role
VALUES
(1, 'Tank'),
(2, 'Damage'),
(3, 'Support');
GO

INSERT INTO AttackType
VALUES
(1, 'Hitscan', 'Instant hit weapon'),
(2, 'Projectile', 'Projectile based weapon'),
(3, 'Melee', 'Close range attacks');
GO

INSERT INTO SubRole
VALUES
(1, 'Bruiser'),
(2, 'Initiator'),
(3, 'Stalwart'),
(4, 'Flanker'),
(5, 'Recon'),
(6, 'Sharpshooter'),
(7, 'Specialist'),
(8, 'Medic'),
(9, 'Survivor'),
(10, 'Tactician');
GO

INSERT INTO Playstyle
VALUES
(1, 'Fast high-mobility team composition', 'Dive'),
(2, 'Close-range team composition', 'Brawl'),
(3, 'Long-range pressure composition', 'Poke'),
(4, 'Fast speed-boosted brawl composition', 'Rush'),
(5, 'Focuses on side-angle picks', 'Flank'),
(6, 'Defensive area-control composition', 'Bunker');
GO

INSERT INTO RangeType
VALUES
(1, 1, 'Long', 'Long range hitscan attacks'),
(2, 1, 'Medium', 'Medium range hitscan attacks'),
(3, 2, 'Long', 'Long range projectile attacks'),
(4, 2, 'Medium', 'Medium range projectile attacks'),
(5, 3, 'Close', 'Close range melee attacks');
GO

INSERT INTO MapType
VALUES
(1, 'Control'),
(2, 'Escort'),
(3, 'Hybrid'),
(4, 'Push'),
(5, 'Flashpoint');
GO

INSERT INTO Hero
VALUES
(1, 3, 1, 1, 'Reinhardt', 625, 'Crusader tank hero', '2016-05-24'),
(2, 2, 1, 2, 'Winston', 475, 'Mobile scientist tank', '2016-05-24'),
(3, 1, 1, 3, 'Sigma', 550, 'Gravity manipulating tank', '2019-08-13'),

(4, 1, 2, 4, 'Tracer', 175, 'Mobile time-jumping hero', '2016-05-24'),
(5, 2, 2, 5, 'Hanzo', 250, 'Projectile archer hero', '2016-05-24'),
(6, 1, 2, 6, 'Widowmaker', 200, 'Long range sniper hero', '2016-05-24'),
(7, 2, 2, 7, 'Junkrat', 250, 'Explosives specialist hero', '2016-05-24'),

(8, 2, 3, 8, 'Mercy', 225, 'Healing support hero', '2016-05-24'),
(9, 2, 3, 9, 'Moira', 250, 'Self-sustaining support hero', '2017-11-16'),
(10, 2, 3, 10, 'Kiriko', 225, 'Mobile support hero', '2022-10-04');
GO

