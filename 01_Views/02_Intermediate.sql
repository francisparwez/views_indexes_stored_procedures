-- Q11. Create a View using LEFT JOIN
-- Problem:
--     Management wants a customer report that also includes customers who have never placed an order.
-- Task:
--     Create vw_AllCustomerOrders displaying customer names and their OrderID. Customers without orders must still appear.
-- Hint:
--     LEFT JOIN , NULL .

USE EcommerceDB;
GO

CREATE VIEW vw_AllCustomerOrders AS
SELECT u.UserID, u.FirstName, u.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Users u
    LEFT JOIN Orders o ON u.UserID = o.UserID;
GO

SELECT * FROM vw_AllCustomerOrders WHERE OrderID IS NULL;

-- Q12. Create a View using CASE WHEN
-- Problem:
--     Management wants orders classified into three categories:
--         High Value: amount greater than or equal to 100,000.
--         Medium Value: amount greater than or equal to 25,000.
--         Low Value: everything else.
-- Task:
--     Create vw_OrderValueCategory .
-- Hint:
--     CASE WHEN , ELSE , END

USE EcommerceDB;
GO

CREATE VIEW vw_OrderValueCategory AS
SELECT
    OrderID,
    UserID,
    TotalAmount,
    CASE
        WHEN TotalAmount >= 100000 THEN 'High Value'
        WHEN TotalAmount >= 25000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS OrderCategory
FROM Orders;
GO

SELECT * FROM vw_OrderValueCategory;

--Q13. Filter grouped results using HAVING
--Problem:
--	Management wants customers who have placed at least two orders.
--Task:
--	Create vw_FrequentCustomers .
--Hint:
--	COUNT(),
--	GROUP BY,
--	HAVING

USE EcommerceDB;
GO

CREATE VIEW vw_FrequentCustomers AS
SELECT UserID, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY
    UserID
HAVING
    COUNT(OrderID) >= 2;
GO

SELECT * FROM vw_FrequentCustomers;

-- Q14. Create a View using a subquery
-- Problem: Management wants to identify products priced above the average product price.
-- Task: Create vw_AboveAverageProducts .
-- Hint: Scalar subquery, AVG() .

USE EcommerceDB;
GO

CREATE VIEW vw_AboveAverageProducts AS
SELECT
    ProductID,
    ProductName,
    Category,
    Price
FROM Products
WHERE
    Price > (
        SELECT AVG(Price)
        FROM Products
    );
GO

SELECT * FROM vw_AboveAverageProducts;

-- Q15. Create a View using a CTE
-- Problem:
--     Management wants a customer revenue report showing customers whose completed-order revenue exceeds 50,000.
-- Task: Create vw_HighValueCustomers .
-- Hint: WITH , CTE, SUM() , HAVING

USE EcommerceDB;
GO

CREATE VIEW vw_HighValueCustomers AS
WITH
    CustomerRevenue AS (
        SELECT UserID, SUM(TotalAmount) AS TotalRevenue
        FROM Orders
        WHERE
            OrderStatus = 'Completed'
        GROUP BY
            UserID
    )
SELECT UserID, TotalRevenue
FROM CustomerRevenue
WHERE
    TotalRevenue > 50000;
GO

SELECT * FROM vw_HighValueCustomers;

-- Q16. Create a View with WITH CHECK OPTION
-- Problem: Management wants a View containing only Karachi customers. They also want to prevent users from inserting or updating records through the View if those records do not
-- satisfy the Karachi filter.
-- Task: Create vw_KarachiUsersRestricted .
-- Hint: WITH CHECK OPTION

USE EcommerceDB;
GO

CREATE VIEW vw_KarachiUsersRestricted AS
SELECT
    UserID,
    FirstName,
    LastName,
    Email,
    City
FROM Users
WHERE
    City = 'Karachi'
WITH
    CHECK OPTION;
GO

SELECT * FROM vw_KarachiUsersRestricted;

-- Q17. Create a View using SCHEMABINDING
-- Problem: The database administrator wants to protect a View from changes to its underlying table structure that would invalidate the View.
-- Task: Create vw_ProductSummaryBound .
-- Hint: WITH SCHEMABINDING . Use schema-qualified table names and explicitly list columns.

USE EcommerceDB;
GO

CREATE VIEW dbo.vw_ProductSummaryBound
WITH
    SCHEMABINDING AS
SELECT ProductID, ProductName, Price
FROM dbo.Products;
GO

SELECT * FROM vw_ProductSummaryBound;

-- Q18. Identify the highest-value order per customer
-- Problem: Management wants to identify each customer's largest order.
-- Task: Create vw_LargestCustomerOrder .
-- Hint: MAX() , GROUP BY , JOIN.

USE EcommerceDB;
GO

CREATE VIEW vw_LargestCustomerOrder AS
WITH
    MaxOrders AS (
        SELECT UserID, MAX(TotalAmount) AS HighestOrder
        FROM Orders
        GROUP BY
            UserID
    )
SELECT o.UserID, o.OrderID, o.TotalAmount
FROM Orders o
    INNER JOIN MaxOrders m ON o.UserID = m.UserID
    AND o.TotalAmount = m.HighestOrder;
GO

SELECT * FROM vw_LargestCustomerOrder;

-- Q19. Create a View using a window function
-- Problem: Management wants every order ranked by amount within its customer group.
-- Task: Create vw_CustomerOrderRanking .
-- Hint: ROW_NUMBER() , OVER() , PARTITION BY , ORDER BY .

USE EcommerceDB;
GO

CREATE VIEW vw_CustomerOrderRanking AS
SELECT
    OrderID,
    UserID,
    TotalAmount,
    ROW_NUMBER() OVER (
        PARTITION BY
            UserID
        ORDER BY TotalAmount DESC, OrderID
    ) AS OrderRank
FROM Orders;
GO

SELECT * FROM vw_CustomerOrderRanking;

-- Q20. Understand View performance and dependencies
-- Problem: You have created several Views using JOINs, aggregations and subqueries. Management reports that some reports are slow.
-- Task: Inspect the View definition and its dependencies, and retrieve its execution plan.
-- Hint: sp_helptext , sys.sql_expression_dependencies , Actual Execution Plan.

USE EcommerceDB;
GO

SELECT
    name,
    schema_id,
    OBJECT_ID (
        QUOTENAME (SCHEMA_NAME (schema_id)) + '.' + QUOTENAME (name)
    ) AS ViewObjectID
FROM sys.views
WHERE
    name = 'vw_OrderDetails';
GO

-- Inspect View definition
EXEC sp_helptext 'dbo.vw_OrderDetails';
GO

-- Inspect View dependencies
SELECT
    OBJECT_SCHEMA_NAME (referencing_id) AS referencing_schema_name,
    OBJECT_NAME (referencing_id) AS referencing_entity_name,
    referenced_schema_name,
    referenced_entity_name
FROM sys.sql_expression_dependencies
WHERE
    referencing_id = OBJECT_ID ('dbo.vw_OrderDetails');
GO

-- Query the View
SELECT * FROM dbo.vw_OrderDetails;
GO