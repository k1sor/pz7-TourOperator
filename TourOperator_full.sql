-- ============================================================
--  Практическая работа № 7. TourOperator
--  Таблицы, необходимые для авторизации и аудита входов
-- ============================================================

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

USE master;
GO

IF DB_ID(N'TourOperator') IS NULL
    CREATE DATABASE TourOperator;
GO

USE TourOperator;
GO

IF OBJECT_ID(N'dbo.Roles', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Roles
    (
        RoleID   INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Roles PRIMARY KEY,
        RoleName NVARCHAR(50)      NOT NULL CONSTRAINT UQ_Roles_RoleName UNIQUE
    );
END
GO

IF OBJECT_ID(N'dbo.Users', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users
    (
        UserID       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Users PRIMARY KEY,
        Login        NVARCHAR(50)      NULL CONSTRAINT UQ_Users_Login UNIQUE,
        PasswordHash NVARCHAR(64)      NULL,
        FirstName    NVARCHAR(50)      NOT NULL,
        LastName     NVARCHAR(50)      NOT NULL,
        RoleID       INT               NOT NULL,
        CreatedAt    DATETIME2         NOT NULL,
        MiddleName   NVARCHAR(50)      NULL,
        BirthDate    DATE              NULL,
        Passport     NVARCHAR(50)      NULL,
        Phone        NVARCHAR(50)      NULL,
        Email        NVARCHAR(100)     NULL,
        CONSTRAINT FK_Users_Roles FOREIGN KEY (RoleID) REFERENCES dbo.Roles (RoleID)
    );
END
GO

IF OBJECT_ID(N'dbo.LoginHistory', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.LoginHistory
    (
        Id          INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_LoginHistory PRIMARY KEY,
        UserLogin   NVARCHAR(50)      NOT NULL,
        AttemptTime DATETIME          NOT NULL,
        IsSuccess   BIT               NOT NULL,
        FailReason  NVARCHAR(200)     NULL
    );
END
GO

-- Роли
IF NOT EXISTS (SELECT 1 FROM dbo.Roles WHERE RoleName = N'Клиент')
    INSERT INTO dbo.Roles (RoleName) VALUES (N'Клиент');

IF NOT EXISTS (SELECT 1 FROM dbo.Roles WHERE RoleName = N'Менеджер')
    INSERT INTO dbo.Roles (RoleName) VALUES (N'Менеджер');

IF NOT EXISTS (SELECT 1 FROM dbo.Roles WHERE RoleName = N'Администратор')
    INSERT INTO dbo.Roles (RoleName) VALUES (N'Администратор');
GO

-- Тестовые пользователи (пароли: 123, manager, admin)
DECLARE @clientRole INT = (SELECT RoleID FROM dbo.Roles WHERE RoleName = N'Клиент');
DECLARE @managerRole INT = (SELECT RoleID FROM dbo.Roles WHERE RoleName = N'Менеджер');
DECLARE @adminRole INT = (SELECT RoleID FROM dbo.Roles WHERE RoleName = N'Администратор');

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Login = N'kramskoi')
    INSERT INTO dbo.Users (Login, PasswordHash, FirstName, LastName, RoleID, CreatedAt)
    VALUES (N'kramskoi', N'A665A45920422F9D417E4867EFDC4FB8A04A1F3FFF1FA07E998E86F7F7A27AE3', N'Николай', N'Крамской', @clientRole, SYSDATETIME());

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Login = N'manager')
    INSERT INTO dbo.Users (Login, PasswordHash, FirstName, LastName, RoleID, CreatedAt)
    VALUES (N'manager', N'6EE4A469CD4E91053847F5D3FCB61DBCC91E8F0EF10BE7748DA4C4A1BA382D17', N'Тест', N'Менеджер', @managerRole, SYSDATETIME());

IF NOT EXISTS (SELECT 1 FROM dbo.Users WHERE Login = N'admin')
    INSERT INTO dbo.Users (Login, PasswordHash, FirstName, LastName, RoleID, CreatedAt)
    VALUES (N'admin', N'8C6976E5B5410415BDE908BD4DEE15DFB167A9C873FC4BB8A81F6F2AB448A918', N'Тест', N'Администратор', @adminRole, SYSDATETIME());
GO
