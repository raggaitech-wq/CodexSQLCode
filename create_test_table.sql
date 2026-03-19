-- Create a sample database (optional)
IF DB_ID('GitTestDB') IS NULL
BEGIN
    CREATE DATABASE GitTestDB;
END
GO

USE GitTestDB;
GO

-- Create a sample table
IF OBJECT_ID('dbo.Users', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Users (
        UserID INT IDENTITY(1,1) PRIMARY KEY,
        Username NVARCHAR(50) NOT NULL,
        Email NVARCHAR(100) NOT NULL,
        CreatedAt DATETIME DEFAULT GETDATE()
    );
END
GO

-- Insert test data
INSERT INTO dbo.Users (Username, Email)
VALUES 
('alice', 'alice@example.com'),
('bob', 'bob@example.com'),
('charlie', 'charlie@example.com');
GO

-- Query the data
SELECT * FROM dbo.Users;
GO