-- Q11. Create a filtered index
-- Problem: The operations team frequently retrieves only pending orders.
-- Task: Create an index that contains only records where OrderStatus is Pending.
-- Hint: WHERE inside an index definition.
-- Explanation: A filtered index stores only rows meeting the filter condition. It can reduce index size and maintenance overhead when only a subset of records is frequently queried.

USE EcommerceDB;
GO

-- Remove the index if it already exists
DROP INDEX IF EXISTS IX_Orders_Pending ON dbo.Orders;
GO

-- Create a filtered nonclustered index
CREATE NONCLUSTERED INDEX IX_Orders_Pending ON dbo.Orders (OrderDate) INCLUDE (UserID, TotalAmount)
WHERE
    OrderStatus = 'Pending';
GO

-- verifying created nonclustered index

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    has_filter AS HasFilter,
    filter_definition AS FilterDefinition
FROM sys.indexes
WHERE
    name = 'IX_Orders_Pending'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q12. Create a composite index with INCLUDE

-- Problem: The finance team frequently runs this query:
-- SELECT
--     UserID,
--     OrderDate,
--     TotalAmount
-- FROM Orders
-- WHERE
--     UserID = 1
--     AND OrderDate >= '2025-10-01';
-- Task: Design an index to support this query.
-- Hint: Composite index and included columns.

USE EcommerceDB;
GO

CREATE NONCLUSTERED INDEX IX_Orders_UserID_Date_Include ON dbo.Orders (UserID, OrderDate) INCLUDE (TotalAmount);
GO

-- verifying created nonclustered index

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    has_filter AS HasFilter
FROM sys.indexes
WHERE
    name = 'IX_Orders_UserID_Date_Include'
    AND object_id = OBJECT_ID ('dbo.Orders');

-- Q13. Understand index key order
-- Problem: You have a composite index on UserID and OrderDate.
-- Management frequently runs two types of queries:
--     1. Search by UserID.
--     2. Search by OrderDate only.
-- Task: Explain whether the existing index efficiently supports both queries and create an
-- additional index if appropriate.
-- Hint: Composite index leftmost-prefix principle.

-- Explanation: An index on (UserID, OrderDate) can support searches by UserID and by both columns together. It is generally not an efficient direct access path for searching by OrderDate alone.

USE EcommerceDB;
GO

-- Inspect the existing indexes on Orders
SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE
    object_id = OBJECT_ID ('dbo.Orders')
    AND name IN (
        'IX_Orders_UserID_OrderDate',
        'IX_Orders_OrderDate'
    );
GO

-- Test 1: Search by UserID
SELECT * FROM dbo.Orders WHERE UserID = 1;
GO

-- Test 2: Search by OrderDate only
SELECT * FROM dbo.Orders WHERE OrderDate >= '2025-01-01';
GO

-- Explanation:
-- IX_Orders_UserID_OrderDate supports searches using UserID
-- and searches using both UserID and OrderDate.
--
-- It is not generally an efficient direct access path
-- for searches using OrderDate alone.
--
-- IX_Orders_OrderDate provides a separate index for
-- searches using OrderDate.

--
--
--

-- Q14. Create an index to support JOIN operations
-- Problem: The application frequently joins Orders with Users using UserID.
-- Task: Inspect existing indexes and create a suitable nonclustered index on Orders.UserID if one does not already exist.
-- Hint: sys.indexes , CREATE INDEX

-- Explanation: The index provides an access path for joins and searches involving UserID.
-- A foreign-key constraint does not automatically create an index on the referencing column in SQL Server.

USE EcommerceDB;
GO

-- Create an index on Orders.UserID if it does not already exist
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE
        object_id = OBJECT_ID ('dbo.Orders')
        AND name = 'IX_Orders_UserID'
) BEGIN CREATE NONCLUSTERED INDEX IX_Orders_UserID ON dbo.Orders (UserID);

END;
GO

-- Verify the index
SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE
    object_id = OBJECT_ID ('dbo.Orders')
    AND name = 'IX_Orders_UserID';
GO

-- Q15. Inspect index fragmentation
-- Problem: Your database administrator suspects that some indexes have become fragmented after repeated data modifications.
-- Task: Retrieve fragmentation information for Orders indexes.
-- Hint: sys.dm_db_index_physical_stats

-- Explanation: The dynamic management function provides physical index statistics, including fragmentation percentage and page count.
-- Best practice: Do not rebuild every index automatically. Consider fragmentation, page count, workload and actual performance.

USE EcommerceDB;
GO

SELECT
    OBJECT_NAME (ips.object_id) AS TableName,
    i.name AS IndexName,
    ips.index_type_desc,
    ips.avg_fragmentation_in_percent,
    ips.page_count
FROM sys.dm_db_index_physical_stats (
        DB_ID (), OBJECT_ID ('dbo.Orders'), NULL, NULL, 'LIMITED'
    ) AS ips
    INNER JOIN sys.indexes AS i ON ips.object_id = i.object_id
    AND ips.index_id = i.index_id
WHERE
    i.name IS NOT NULL;
GO

-- Q16. Reorganise an index
-- Problem: The database administrator has decided that a particular Orders index needs reorganisation.
-- Task: Reorganise IX_Orders_OrderDate .
-- Hint: ALTER INDEX , REORGANIZE .

-- Explanation: REORGANIZE performs an online, incremental defragmentation of the leaf level of an index. It is generally less resource-intensive than a rebuild.

USE EcommerceDB;
GO

SELECT
    OBJECT_NAME (ips.object_id) AS TableName,
    i.name AS IndexName,
    ips.avg_fragmentation_in_percent AS FragmentationPercentage,
    ips.page_count AS PageCount
FROM sys.dm_db_index_physical_stats (
        DB_ID (), OBJECT_ID ('dbo.Orders'), NULL, NULL, 'LIMITED'
    ) AS ips
    INNER JOIN sys.indexes AS i ON ips.object_id = i.object_id
    AND ips.index_id = i.index_id
WHERE
    i.name = 'IX_Orders_OrderDate';
GO

ALTER INDEX IX_Orders_OrderDate ON dbo.Orders REORGANIZE;
GO

SELECT
    OBJECT_NAME (ips.object_id) AS TableName,
    i.name AS IndexName,
    ips.avg_fragmentation_in_percent AS FragmentationPercentage,
    ips.page_count AS PageCount
FROM sys.dm_db_index_physical_stats (
        DB_ID (), OBJECT_ID ('dbo.Orders'), NULL, NULL, 'LIMITED'
    ) AS ips
    INNER JOIN sys.indexes AS i ON ips.object_id = i.object_id
    AND ips.index_id = i.index_id
WHERE
    i.name = 'IX_Orders_OrderDate';
GO

-- Q17. Rebuild an index
-- Problem: An Orders index requires a full rebuild based on the administrator's maintenance assessment.
-- Task: Rebuild IX_Orders_OrderDate.
-- Hint:
--     ALTER INDEX
--     REBUILD

-- Explanation: REBUILD recreates the index structure and updates index statistics as part of the operation.
-- The operation can consume considerable CPU, memory and transaction log resources. Its online availability depends on SQL Server edition, version and index characteristics.

USE EcommerceDB;
GO

ALTER INDEX IX_Orders_OrderDate ON Orders REBUILD;
GO

-- Q18. Identify unused indexes
-- Problem: The database administrator wants to investigate whether an index is being used.
-- Task: Retrieve index usage statistics for Orders.
-- Hint: sys.dm_db_index_usage_stats

SELECT
    OBJECT_NAME (i.object_id) AS TableName,
    i.name AS IndexName,
    ius.user_seeks,
    ius.user_scans,
    ius.user_lookups,
    ius.user_updates
FROM sys.indexes i
    LEFT JOIN sys.dm_db_index_usage_stats ius ON i.object_id = ius.object_id
    AND i.index_id = ius.index_id
    AND ius.database_id = DB_ID ()
WHERE
    i.object_id = OBJECT_ID ('dbo.Orders')
    AND i.index_id > 0;
GO

-- Explanation:
-- user_seeks : Number of user seeks.
-- user_scans : Number of user scans.
-- user_lookups : Number of user lookups.
-- user_updates : Number of user update operations affecting the index.
-- Important: These statistics reset when SQL Server restarts and may be affected by database
-- lifecycle events. Do not drop an index solely because its usage counters are currently zero.