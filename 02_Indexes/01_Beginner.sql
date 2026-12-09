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