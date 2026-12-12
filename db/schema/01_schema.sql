USE Project3D63W5;
GO

CREATE TABLE AttackType
(
    AttackTypeId TINYINT PRIMARY KEY,
    AttackTypeName VARCHAR(20),
    AttackTypeDescription VARCHAR(255)
);
GO

CREATE TABLE Role
(
    RoleId TINYINT PRIMARY KEY,
    RoleName VARCHAR(20)
);
GO

CREATE TABLE Playstyle
(
    PlayStyleId TINYINT PRIMARY KEY,
    PlayStyleDescription VARCHAR(255),
    PlayStyleName VARCHAR(20)
);
GO

CREATE TABLE SubRole
(
    SubRoleId TINYINT PRIMARY KEY,
    SubRoleName VARCHAR(20)
);
GO

CREATE TABLE MapType
(
    TypeId TINYINT PRIMARY KEY,
    TypeName VARCHAR(20)
);
GO

CREATE TABLE RangeType
(
    RangeTypeId TINYINT PRIMARY KEY,
    AttackTypeId TINYINT NOT NULL,
    RangeTypeName VARCHAR(20),
    RangeTypeDescription VARCHAR(255),

    FOREIGN KEY (AttackTypeId)
        REFERENCES AttackType(AttackTypeId)
);
GO

CREATE TABLE Hero
(
    HeroId TINYINT PRIMARY KEY,
    AttackTypeId TINYINT NOT NULL,
    RoleId TINYINT NOT NULL,
    SubRoleId TINYINT NOT NULL,
    HeroName VARCHAR(50),
    HeroHealth SMALLINT,
    HeroDescription VARCHAR(255),
    DateAdded DATE,

    FOREIGN KEY (AttackTypeId)
        REFERENCES AttackType(AttackTypeId),

    FOREIGN KEY (RoleId)
        REFERENCES Role(RoleId),

    FOREIGN KEY (SubRoleId)
        REFERENCES SubRole(SubRoleId)
);
GO

CREATE TABLE Map
(
    MapId TINYINT PRIMARY KEY,
    TypeId TINYINT NOT NULL,
    MapName VARCHAR(50),

    FOREIGN KEY (TypeId)
        REFERENCES MapType(TypeId)
);
GO

CREATE TABLE HeroPlaystyle
(
    HeroId TINYINT,
    PlayStyleId TINYINT,

    PRIMARY KEY (HeroId, PlayStyleId),

    FOREIGN KEY (HeroId)
        REFERENCES Hero(HeroId),

    FOREIGN KEY (PlayStyleId)
        REFERENCES Playstyle(PlayStyleId)
);
GO