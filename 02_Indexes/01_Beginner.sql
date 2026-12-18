-- 01. Understand existing indexes
-- Problem:
--     You have inherited the EcommerceDB database and want to inspect the indexes already created on the Users table.
-- Task:
--     Retrieve index names, types and uniqueness information.
-- Hint:
--     sys.indexes , OBJECT_ID()

USE EcommerceDB;
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique,
    is_primary_key AS IsPrimaryKey
FROM sys.indexes
WHERE
    object_id = OBJECT_ID ('dbo.Users');

-- 1. PK_Users
-- - Clustered index created by the primary key constraint.
-- - Enforces uniqueness on UserID.
-- - Organises the table's data according to its clustered index key.
-- 2. UQ_Users_Email
-- - Nonclustered unique index created by the UNIQUE constraint on Email.
-- - Prevents duplicate email addresses.
-- - Is not a primary key.

-- Q2. Create a nonclustered index
-- Problem: Customer service frequently searches customers by City.
-- Task: Create a nonclustered index named IX_Users_City on the City column.
-- Hint: CREATE NONCLUSTERED INDEX , ON

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Users_City ON Users (City);
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    name = 'IX_Users_City'
    AND object_id = OBJECT_ID ('dbo.Users');

-- Q3. Create an index on OrderDate
-- Problem: Management frequently retrieves orders placed on specific dates.
-- Task: Create IX_Orders_OrderDate on the OrderDate column.
-- Hint: CREATE INDEX .

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Orders_OrderDate ON Orders (OrderDate);
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    name = 'IX_Orders_OrderDate'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q4. Create an index on OrderStatus
-- Problem: The operations team frequently retrieves pending orders.
-- Task: Create IX_Orders_OrderStatus .
-- Hint: Index the column used in the WHERE condition.

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Orders_OrderStatus ON Orders (OrderStatus);
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    name = 'IX_Orders_OrderStatus'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q5. Create a unique index
-- Problem: Management wants to ensure that no two users can share the same email address.
-- The Email column already has a UNIQUE constraint in our schema.
-- Task: Understand how to create a unique index for a similar column that does not already
-- have a uniqueness constraint.
-- Hint: CREATE UNIQUE INDEX .

USE EcommerceDB;
GO

DROP TABLE IF EXISTS dbo.Usernames;
GO

CREATE TABLE Usernames (
    UsernameID INT IDENTITY (1, 1) PRIMARY KEY,
    Username VARCHAR(50) NOT NULL
);
GO

CREATE UNIQUE NONCLUSTERED INDEX IX_Usernames_Username ON Usernames (Username);
GO

INSERT INTO Usernames (Username) VALUES ('francis');
GO

-- DUPLICATE username
INSERT INTO Usernames (Username) VALUES ('francis');
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    name = 'IX_Usernames_Username'
    AND object_id = OBJECT_ID ('dbo.Usernames');

-- Q6. Create a composite index
-- Problem: The sales team frequently searches orders by UserID and OrderDate together.
-- Task: Create IX_Orders_UserID_OrderDate .
-- Hint: Multiple columns inside one index definition.

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Orders_UserID_OrderDate ON Orders (UserID, OrderDate);
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE
    name = 'IX_Orders_UserID_OrderDate'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q7. Create a clustered index on a new table
-- Problem: You want to understand how clustered indexes work without interfering with the existing primary-key indexes.
-- Task: Create a practice table and a clustered index on its CustomerID.
-- Hint: CREATE TABLE , CREATE CLUSTERED INDEX

USE EcommerceDB;
GO

CREATE TABLE CustomerIndexDemo (
    CustomerID INT NOT NULL,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);
GO
CREATE CLUSTERED INDEX IX_CustomerIndexDemo_CustomerID ON CustomerIndexDemo (CustomerID);
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    object_id = OBJECT_ID ('dbo.CustomerIndexDemo');

-- Q8. Create a nonclustered index with INCLUDE
-- Problem: Customer service searches users by City and frequently displays their names and email addresses.
-- Task: Create an index on City that also includes FirstName, LastName and Email.
-- Hint: INCLUDE .

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Users_City_Include ON dbo.Users (City) INCLUDE (FirstName, LastName, Email);
GO

-- Q9. Delete an index
-- Problem: You have determined that an index named IX_Orders_OrderStatus is no longer required.
-- Task: Remove it safely.
-- Hint: DROP INDEX IF EXISTS

USE EcommerceDB;
GO

DROP INDEX IF EXISTS IX_Orders_OrderStatus ON Orders;
GO

SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE
    name = 'IX_Orders_OrderStatus'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q10. Compare table scanning and index usage
-- Problem: You want to understand how SQL Server executes a query that filters users by City.
-- Task: Retrieve Karachi customers and inspect the execution plan.
-- Hint: Actual Execution Plan in SSMS, Index Seek, Index Scan, Table Scan.

-- Explanation: Execute this query in SSMS with Include Actual Execution Plan enabled (Ctrl + M).
-- Inspect whether SQL Server chooses an Index Seek, Index Scan or another access method.
-- An Index Seek navigates to matching index entries. A scan reads through an index or table structure.
-- Important: SQL Server's optimiser chooses the execution plan based on estimated cost. An index does not guarantee an Index Seek.

USE EcommerceDB;
GO

SELECT UserID, FirstName, LastName, City
FROM dbo.Users
WHERE
    City = 'Karachi';