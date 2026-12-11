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