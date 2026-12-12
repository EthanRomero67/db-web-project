USE Project3D63W5;
GO

DROP VIEW IF EXISTS vwHeroRoles;
GO

CREATE VIEW vwHeroRoles
AS
SELECT
    Hero.HeroName,
    Role.RoleName,
    SubRole.SubRoleName
FROM Hero
INNER JOIN Role
    ON Hero.RoleId = Role.RoleId
INNER JOIN SubRole
    ON Hero.SubRoleId = SubRole.SubRoleId;
GO


DROP VIEW IF EXISTS vwDamageHeroes;
GO

CREATE VIEW vwDamageHeroes
AS
SELECT
    HeroId,
    HeroName,
    RoleId
FROM Hero
WHERE RoleId = 2
WITH CHECK OPTION;
GO

SELECT * FROM vwHeroRoles;
SELECT * FROM vwDamageHeroes;
