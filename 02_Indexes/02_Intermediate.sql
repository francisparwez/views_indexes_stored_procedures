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