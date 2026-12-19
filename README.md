# SQL Server: Views, Indexes & Stored Procedures

A practical Microsoft SQL Server (T-SQL) learning project containing **60 beginner-to-intermediate exercises** built around a shared e-commerce database. The database setup script creates the schema, inserts sample records and runs verification queries. Beginner Views Q1–Q10 and Intermediate Views Q11–Q20 are implemented in `01_Views/01_Beginner.sql` and `01_Views/02_Intermediate.sql`, respectively; the remaining exercise descriptions define the practice curriculum and are to be implemented.

## Project Overview

This project focuses on three important SQL Server topics:

| Module            | Exercises | Difficulty                        |
| ----------------- | --------: | --------------------------------- |
| Views             |        20 | 10 Beginner + 10 Intermediate     |
| Indexes           |        20 | 10 Beginner + 10 Intermediate     |
| Stored Procedures |        20 | 10 Beginner + 10 Intermediate     |
| **Total**         |    **60** | **30 Beginner + 30 Intermediate** |

Each exercise is based on a business scenario and is documented in the accompanying practice material with a problem statement, task, hint, T-SQL implementation and explanation. Completed exercise scripts are saved in their respective module folders. Currently, Beginner Views Q1–Q10, Intermediate Views Q11–Q20 and Beginner Indexes Q1–Q10 and Intermediate Indexes Q11 are implemented; the remaining Indexes and Stored Procedures exercises are pending.

## Database Context

All exercises use the `EcommerceDB` database.

### Tables

| Table      | Important Columns                                               | Purpose                         |
| ---------- | --------------------------------------------------------------- | ------------------------------- |
| `Users`    | UserID, FirstName, LastName, Email, City, RegistrationDate      | Customer information            |
| `Products` | ProductID, ProductName, Category, Price, StockQuantity          | Product catalogue and inventory |
| `Orders`   | OrderID, UserID, ProductID, OrderDate, TotalAmount, OrderStatus | Customer orders                 |

### Relationships

- `Users.UserID` → `Orders.UserID`
- `Products.ProductID` → `Orders.ProductID`

### Schema Implementation

The setup script implements the three tables with the following database features:

- `IDENTITY(1,1)` primary keys on `Users`, `Products` and `Orders`.
- Clustered primary-key constraints on all three tables.
- A UNIQUE constraint on `Users.Email`.
- Foreign keys from `Orders.UserID` to `Users.UserID` and `Orders.ProductID` to `Products.ProductID`.
- CHECK constraints for positive product prices and order amounts, nonnegative stock quantities, and valid order statuses.
- A default constraint on `Users.RegistrationDate`, using the current SQL Server date when a value is omitted.

The script also includes verification queries for table row counts, customer order counts (using LEFT JOIN), UserID 1 and ProductID 3.

### Sample Data

The setup script creates and populates the database with:

| Table     | Sample Records |
| --------- | -------------: |
| Users     |             35 |
| Products  |             35 |
| Orders    |             70 |
| **Total** |        **140** |

The sample data covers multiple cities and product categories, four order statuses (`Pending`, `Shipped`, `Completed` and `Cancelled`), varied order amounts, and repeat customers. Orders are assigned to the first 25 users, leaving 10 users without orders for LEFT JOIN exercises. The 70 orders reference five of the 35 products, so the remaining products have no matching order records. Order dates range from 2025-01-01 to 2025-03-14.

# Project Structure

```
views_indexes_stored_procedures/
├── 00_Database_Setup
│   └── ecommerce_database.sql
├── 01_Views
│   ├── 01_Beginner.sql
│   └── 02_Intermediate.sql
├── 02_Indexes
│   ├── 01_Beginner.sql
│   └── 02_Intermediate.sql
└── README.md
```

## Database Setup

1. Open SQL Server Management Studio (SSMS).
2. Open `00_Database_Setup/ecommerce_database.sql`.
3. Execute the complete script.
4. Confirm that the verification query returns 35 Users, 35 Products and 70 Orders.
5. Review the final LEFT JOIN query to confirm that users without orders are included.
6. Select `EcommerceDB` before running individual practice scripts.

> **Note:** The script creates `EcommerceDB` only if it does not already exist, but drops and recreates `dbo.Orders`, `dbo.Products` and `dbo.Users` whenever the script is rerun. Existing records and table-level changes will be deleted. Run it only in this practice database.

## Module 1 – Views

**20 Questions · 10 Beginner + 10 Intermediate**

The questions below describe the View exercises. Q1–Q10 are implemented in `01_Views/01_Beginner.sql`, and Q11–Q20 are implemented in `01_Views/02_Intermediate.sql`; the database setup script itself does not create Views.

**Completed implementations — Q1–Q20:** The script selects `EcommerceDB`, creates `vw_Users` to expose all columns from `Users`, and verifies it with a SELECT query. It creates `vw_UserContactDetails` with only `UserID`, `FirstName`, `LastName`, `Email` and `City`, then queries that View. Q3 creates `vw_KarachiUsers` using `WHERE City = 'Karachi'`. Q4 creates `vw_RecentUsers` and sorts its results by `RegistrationDate DESC` in the outer SELECT, since a View does not guarantee row ordering. Q5 creates `vw_UserOrders` by joining `Users` and `Orders` with `INNER JOIN` on `UserID`. Q6 creates `vw_OrderDetails` by joining `Orders` to `Users` and `Products`. Q7 creates `vw_CustomerOrderCount` using `COUNT(OrderID)` and `GROUP BY UserID`. Q8 creates `vw_CustomerRevenue` using `SUM(TotalAmount)` and `GROUP BY UserID` to calculate each customer's total order amount across all order statuses. Q9 modifies `vw_Users` with `ALTER VIEW` to expose only `UserID`, `FirstName`, `LastName` and `City`, replacing its original definition without dropping and recreating the View. Q10 safely removes `vw_KarachiUsers` with `DROP VIEW IF EXISTS`; this removes the View definition without deleting the underlying `Users` table or its records. Q11 creates `vw_AllCustomerOrders` by LEFT JOINing `Users` to `Orders` on `UserID`, preserving customers who have no orders and returning NULL for their order columns. The verification query filters the View with `WHERE OrderID IS NULL` to display those customers specifically. Q12 creates `vw_OrderValueCategory` using a `CASE` expression to classify orders as `High Value` when `TotalAmount >= 100000`, `Medium Value` when `TotalAmount >= 25000`, and `Low Value` otherwise. Q13 creates `vw_FrequentCustomers` using `COUNT(OrderID)` and `GROUP BY UserID`, then applies `HAVING COUNT(OrderID) >= 2` to return customers with at least two orders; it verifies the View with a SELECT query. Q14 creates `vw_AboveAverageProducts` using a scalar subquery with `AVG(Price)` to return products whose prices exceed the average price across all products; it verifies the View with a SELECT query. Q15 creates `vw_HighValueCustomers` using a CTE named `CustomerRevenue` to calculate each customer's revenue from `Completed` orders with `SUM(TotalAmount)`, groups by `UserID`, and returns customers whose total completed-order revenue exceeds 50,000; it verifies the View with a SELECT query. Q16 creates `vw_KarachiUsersRestricted` to expose Karachi customers only and applies `WITH CHECK OPTION` so inserts or updates made through the View cannot create rows that fail the `City = 'Karachi'` filter; it verifies the View with a SELECT query. Q17 creates the schema-bound View `dbo.vw_ProductSummaryBound` using `WITH SCHEMABINDING`, explicitly lists `ProductID`, `ProductName` and `Price`, and references the table with the schema-qualified name `dbo.Products`; it verifies the View with a SELECT query. Q18 creates `vw_LargestCustomerOrder` using a CTE named `MaxOrders` to calculate each customer's maximum `TotalAmount` with `MAX()` and `GROUP BY UserID`, then joins the CTE back to `Orders` on `UserID` and the maximum amount to return the corresponding order details. If a customer has multiple orders tied at the maximum amount, all tied orders are returned; the View is verified with a SELECT query. Q19 creates `vw_CustomerOrderRanking` using `ROW_NUMBER()` with `OVER()` and `PARTITION BY UserID` to rank each customer's orders by `TotalAmount DESC`, using `OrderID` as the secondary sort column; the View is verified with a SELECT query. Q20 checks that `dbo.vw_OrderDetails` exists through `sys.views`, displays its definition with `sp_helptext`, retrieves its referenced tables through `sys.sql_expression_dependencies`, and queries the View. The Actual Execution Plan is retrieved separately in SSMS by enabling Include Actual Execution Plan (Ctrl+M) before executing the query. Each created or modified View is queried for verification; Views store query definitions rather than separate copies of the table data.

### Learning Objectives

- Create and query Views.
- Select specific columns and filter records.
- Combine tables using INNER JOIN and LEFT JOIN.
- Build aggregate Views using COUNT, SUM and GROUP BY.
- Modify and drop Views.
- Use CASE expressions, HAVING, subqueries and CTEs.
- Apply WITH CHECK OPTION and SCHEMABINDING.
- Use window functions in Views.
- Inspect View definitions, dependencies and execution plans.

### Beginner Exercises (Q1–Q10)

| Question | Objective / Implementation                                                                                                                                                                                                                          |
| -------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Q1       | <u>Completed</u> — create `vw_Users` to expose all columns from `Users`; verify it with `SELECT * FROM vw_Users` in `01_Views/01_Beginner.sql`.                                                                                                     |
| Q2       | <u>Completed</u> — create `vw_UserContactDetails` exposing `UserID`, `FirstName`, `LastName`, `Email` and `City`; verify it with `SELECT * FROM vw_UserContactDetails` in `01_Views/01_Beginner.sql`.                                               |
| Q3       | <u>Completed</u> — create `vw_KarachiUsers` with `WHERE City = 'Karachi'` and verify it with `SELECT * FROM vw_KarachiUsers` in `01_Views/01_Beginner.sql`.                                                                                         |
| Q4       | <u>Completed</u> — create `vw_RecentUsers` with registration details and sort the results by `RegistrationDate DESC` in the outer SELECT in `01_Views/01_Beginner.sql`.                                                                             |
| Q5       | <u>Completed</u> — create `vw_UserOrders` using `INNER JOIN` on `UserID` to display matching customer and order details in `01_Views/01_Beginner.sql`.                                                                                              |
| Q6       | <u>Completed</u> — create `vw_OrderDetails` by joining `Orders`, `Users` and `Products` to return customer, product and order details; verify it with `SELECT * FROM vw_OrderDetails` in `01_Views/01_Beginner.sql`.                                |
| Q7       | <u>Completed</u> — create `vw_CustomerOrderCount` using `COUNT(OrderID)` and `GROUP BY UserID`; verify it with `SELECT * FROM vw_CustomerOrderCount` in `01_Views/01_Beginner.sql`.                                                                 |
| Q8       | <u>Completed</u> — create `vw_CustomerRevenue` using `SUM(TotalAmount)` and `GROUP BY UserID` to calculate each customer's total order amount across all statuses; verify it with `SELECT * FROM vw_CustomerRevenue` in `01_Views/01_Beginner.sql`. |
| Q9       | <u>Completed</u> — modify `vw_Users` with `ALTER VIEW` to expose only `UserID`, `FirstName`, `LastName` and `City`; verify the revised View with `SELECT * FROM vw_Users` in `01_Views/01_Beginner.sql`.                                            |
| Q10      | <u>Completed</u> — safely remove `vw_KarachiUsers` using `DROP VIEW IF EXISTS`; the underlying `Users` table and its records remain intact in `01_Views/01_Beginner.sql`.                                                                           |

### Intermediate Exercises (Q11–Q20)

| Question | Objective / Implementation                                                                                                                                                                                                                                                                    |
| -------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Q11      | <u>Completed</u> — create `vw_AllCustomerOrders` using `LEFT JOIN` from `Users` to `Orders` on `UserID`, retaining customers without orders; verify those customers with `WHERE OrderID IS NULL` in `01_Views/02_Intermediate.sql`.                                                           |
| Q12      | <u>Completed</u> — create `vw_OrderValueCategory` using `CASE` to classify orders as High Value (at least 100,000), Medium Value (at least 25,000) or Low Value (otherwise); verify it with `SELECT *` in `01_Views/02_Intermediate.sql`.                                                     |
| Q13      | <u>Completed</u> — create `vw_FrequentCustomers` using `COUNT(OrderID)` and `GROUP BY UserID`, then filter to customers with at least two orders using `HAVING COUNT(OrderID) >= 2`; verify with `SELECT *` in `01_Views/02_Intermediate.sql`.                                                |
| Q14      | <u>Completed</u> — create `vw_AboveAverageProducts` using a scalar subquery with `AVG(Price)` to return products priced above the average product price; verify it with `SELECT *` in `01_Views/02_Intermediate.sql`.                                                                         |
| Q15      | <u>Completed</u> — create `vw_HighValueCustomers` using a CTE that sums `TotalAmount` for each customer's `Completed` orders, then filters to customers with `TotalRevenue > 50000`; verify it with `SELECT *` in `01_Views/02_Intermediate.sql`.                                             |
| Q16      | <u>Completed</u> — create `vw_KarachiUsersRestricted` to show only users whose `City = 'Karachi'`, using `WITH CHECK OPTION` to prevent inserts or updates through the View that do not satisfy the filter; verify with `SELECT *` in `01_Views/02_Intermediate.sql`.                         |
| Q17      | <u>Completed</u> — create `dbo.vw_ProductSummaryBound` using `WITH SCHEMABINDING`, explicitly list `ProductID`, `ProductName` and `Price`, and reference `dbo.Products` with its schema; verify with `SELECT *` in `01_Views/02_Intermediate.sql`.                                            |
| Q18      | <u>Completed</u> — create `vw_LargestCustomerOrder` using a CTE with `MAX(TotalAmount)` and `GROUP BY UserID`, then join it to `Orders` to return each customer's highest-value order; tied highest-value orders are also returned. Verify with `SELECT *` in `01_Views/02_Intermediate.sql`. |
| Q19      | <u>Completed</u> — create `vw_CustomerOrderRanking` using `ROW_NUMBER()` with `PARTITION BY UserID` and `ORDER BY TotalAmount DESC, OrderID` to rank each customer's orders; verify with `SELECT *` in `01_Views/02_Intermediate.sql`.                                                        |
| Q20      | <u>Completed</u> — check that `dbo.vw_OrderDetails` exists, inspect its definition with `sp_helptext`, identify referenced tables through `sys.sql_expression_dependencies`, and query the View; enable Include Actual Execution Plan (Ctrl+M) in SSMS to retrieve its execution plan.        |

## Module 2 – Indexes

**20 Questions · 10 Beginner + 10 Intermediate**

The questions below describe the Index exercises. Beginner Indexes Q1–Q10 are implemented in `02_Indexes/01_Beginner.sql`, and Intermediate Index Q11 is implemented in `02_Indexes/02_Intermediate.sql`. The setup script creates clustered primary-key indexes and the unique constraint on `Users.Email`; it does not create the additional exercise indexes.

### Learning Objectives

- Understand why indexes are used.
- Inspect existing indexes through SQL Server catalog views.
- Create clustered and nonclustered indexes.
- Understand unique and composite indexes.
- Create filtered indexes.
- Use INCLUDE columns to cover queries.
- Understand index key order and the leftmost-prefix principle.
- Inspect fragmentation and index usage.
- Reorganise and rebuild indexes.
- Review execution plans and missing-index recommendations.

### Beginner Exercises (Q1–Q10)

| Question | Objective / Implementation                                                                                                                                                                                                                                                   |
| -------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Q1       | <u>Completed</u> — inspect indexes on `dbo.Users` using `sys.indexes` and `OBJECT_ID()`; retrieve index names, types, uniqueness and primary-key information in `02_Indexes/01_Beginner.sql`.                                                                                |
| Q2       | <u>Completed</u> — create the nonclustered index `IX_Users_City` on `dbo.Users(City)` and verify it through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                                                                                                                   |
| Q3       | <u>Completed</u> — create the nonclustered index `IX_Orders_OrderDate` on `dbo.Orders(OrderDate)` and verify it through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                                                                                                       |
| Q4       | <u>Completed</u> — create the nonclustered index `IX_Orders_OrderStatus` on `dbo.Orders(OrderStatus)` and verify its name, type and uniqueness through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                                                                        |
| Q5       | <u>Completed</u> — create `dbo.Usernames`, add the unique nonclustered index `IX_Usernames_Username` on `Username`, test duplicate-value rejection, and verify the index through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                                              |
| Q6       | <u>Completed</u> — create the nonclustered composite index `IX_Orders_UserID_OrderDate` on `dbo.Orders(UserID, OrderDate)` and verify it through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                                                                              |
| Q7       | <u>Completed</u> — create `dbo.CustomerIndexDemo` with `CustomerID`, `CustomerName` and `City`, add the clustered index `IX_CustomerIndexDemo_CustomerID` on `CustomerID`, and verify it through `sys.indexes` in `02_Indexes/01_Beginner.sql`.                              |
| Q8       | <u>Completed</u> — create the nonclustered covering index `IX_Users_City_Include` on `dbo.Users(City)` with `FirstName`, `LastName` and `Email` as included columns, supporting city searches that return customer contact details in `02_Indexes/01_Beginner.sql`.          |
| Q9       | <u>Completed</u> — remove `IX_Orders_OrderStatus` from `dbo.Orders` using `DROP INDEX IF EXISTS`, then verify its removal through `sys.indexes` in `02_Indexes/01_Beginner.sql`; zero matching rows confirms deletion.                                                       |
| Q10      | <u>Completed</u> — retrieve Karachi users from `dbo.Users` using `WHERE City = 'Karachi'` and inspect the Actual Execution Plan in SSMS (Ctrl+M) to compare the optimiser's access method, such as Index Seek, Index Scan or Table Scan; an index does not guarantee a seek. |

### Intermediate Exercises (Q11–Q20)

| Question | Objective / Implementation                                                                                                                                                                                                                                                         |
| -------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Q11      | <u>Completed</u> — create the filtered nonclustered index `IX_Orders_Pending` on `dbo.Orders(OrderDate)`, including `UserID` and `TotalAmount`, with the filter `OrderStatus = 'Pending'`; verify its filter definition through `sys.indexes` in `02_Indexes/02_Intermediate.sql`. |
| Q12      | Create a composite covering index with INCLUDE.                                                                                                                                                                                                                                    |
| Q13      | Understand composite index key order and create an OrderDate index.                                                                                                                                                                                                                |
| Q14      | Inspect and create an index supporting Orders.UserID joins.                                                                                                                                                                                                                        |
| Q15      | Inspect index fragmentation using `sys.dm_db_index_physical_stats`.                                                                                                                                                                                                                |
| Q16      | Reorganise an index using ALTER INDEX REORGANIZE.                                                                                                                                                                                                                                  |
| Q17      | Rebuild an index using ALTER INDEX REBUILD.                                                                                                                                                                                                                                        |
| Q18      | Inspect index usage statistics using `sys.dm_db_index_usage_stats`.                                                                                                                                                                                                                |
| Q19      | Create an index with FILLFACTOR = 80.                                                                                                                                                                                                                                              |
| Q20      | Review missing-index recommendations using SQL Server DMVs.                                                                                                                                                                                                                        |

## Module 3 – Stored Procedures

**20 Questions · 10 Beginner + 10 Intermediate**

The questions below describe the Stored Procedure exercises to be implemented. The supplied database setup script does not create any Stored Procedures.

### Learning Objectives

- Create and execute Stored Procedures.
- Work with input parameters and default values.
- Use multiple parameters and variables.
- Retrieve and aggregate customer and order information.
- Insert, update and delete records through procedures.
- Return values through OUTPUT parameters.
- Apply conditional logic using IF and CASE.
- Modify existing procedures.
- Handle errors using TRY...CATCH.
- Manage transactions using BEGIN TRANSACTION, COMMIT and ROLLBACK.
- Use parameterised dynamic SQL with sp_executesql.
- Implement pagination using OFFSET and FETCH NEXT.
- Combine multiple SQL operations into reporting procedures.

### Beginner Exercises (Q1–Q10)

| Question | Objective / Implementation                            |
| -------- | ----------------------------------------------------- |
| Q1       | Create and execute a procedure retrieving all users.  |
| Q2       | Retrieve a customer using a UserID input parameter.   |
| Q3       | Search customers using City and FirstName parameters. |
| Q4       | Use a default OrderStatus parameter.                  |
| Q5       | Retrieve orders sorted by TotalAmount descending.     |
| Q6       | Join Users and Orders in a procedure.                 |
| Q7       | Calculate total order revenue using SUM.              |
| Q8       | Count orders per customer using GROUP BY.             |
| Q9       | Insert a customer using procedure parameters.         |
| Q10      | Update a customer's City using UserID.                |

### Intermediate Exercises (Q11–Q20)

| Question | Objective / Implementation                                                             |
| -------- | -------------------------------------------------------------------------------------- |
| Q11      | Return the user count through an OUTPUT parameter.                                     |
| Q12      | Calculate completed-order revenue for a selected customer.                             |
| Q13      | Classify customers based on completed-order revenue using CASE and a CTE.              |
| Q14      | Delete a customer only when they have no orders.                                       |
| Q15      | Modify an existing procedure using ALTER PROCEDURE.                                    |
| Q16      | Handle registration errors using TRY...CATCH.                                          |
| Q17      | Place an order and reduce product stock atomically using a transaction.                |
| Q18      | Search products using parameterised dynamic SQL and sp_executesql.                     |
| Q19      | Retrieve paginated order results using OFFSET and FETCH NEXT.                          |
| Q20      | Build a customer business summary using LEFT JOIN, COUNT, SUM, CASE, COALESCE and MAX. |

## SQL Server Concepts Practised

- DDL: CREATE, ALTER, DROP.
- DML: SELECT, INSERT, UPDATE, DELETE.
- Joins: INNER JOIN, LEFT JOIN.
- Aggregations: COUNT, SUM, AVG, MAX.
- Filtering: WHERE, HAVING, CASE.
- Subqueries and CTEs.
- Window functions: ROW_NUMBER, OVER, PARTITION BY.
- Views: WITH CHECK OPTION, SCHEMABINDING.
- Indexes: CLUSTERED, NONCLUSTERED, UNIQUE, INCLUDE, filtered indexes.
- System catalog views and dynamic management views.
- Stored Procedures, parameters and variables.
- Transactions and error handling.
- Dynamic SQL and pagination.

## Important Implementation Notes

- `UserID`, `ProductID` and `OrderID` are IDENTITY primary keys with clustered primary-key constraints. `Users.Email` has a UNIQUE constraint (normally backed by a unique nonclustered index in SQL Server). The unique-index exercise is conceptual; do not create a duplicate unique index on that column.
- The setup script defines clustered primary keys on all three tables: `Users`, `Products` and `Orders`. The clustered-index exercise therefore needs a separate demonstration table.
- The setup script does not create an `Orders.OrderDate` index. Create it only in the relevant Index exercise, then inspect existing indexes before rerunning that exercise to avoid duplicate index names.
- The `Orders.UserID` and `Orders.ProductID` foreign keys do not automatically create indexes on their referencing columns in SQL Server.
- Index recommendations, fragmentation and usage statistics depend on the workload, SQL Server version, permissions and database lifecycle.
- The order-placement transaction should be tested only in a development database.
- The setup data is synthetic and intended for learning, not production use.
- The script adds CHECK constraints for positive product prices and order amounts, nonnegative stock, and the four allowed order statuses. It also defines a default `RegistrationDate` for new users.

## Learning Checklist

- [x] Prepare the EcommerceDB creation and three-table setup script.
- [x] Add INSERT statements for 35 Users, 35 Products and 70 Orders.
- [x] Include record-count and customer-order verification queries.
- [x] Execute the setup script in SSMS and verify 35 Users, 35 Products and 70 Orders.
- [x] Complete Beginner Views Q1: create and query `vw_Users`.
- [x] Complete Beginner Views Q2: create and query `vw_UserContactDetails` with selected customer contact columns.
- [x] Complete Beginner Views Q3: create and query `vw_KarachiUsers` to filter users by city.
- [x] Complete Beginner Views Q4: create `vw_RecentUsers` and sort its results by registration date descending.
- [x] Complete Beginner Views Q5: create `vw_UserOrders` using INNER JOIN to retrieve customer and order details.
- [x] Complete Beginner Views Q6: create `vw_OrderDetails` by joining Orders, Users and Products.
- [x] Complete Beginner Views Q7: create `vw_CustomerOrderCount` using COUNT and GROUP BY.
- [x] Complete Beginner Views Q8: create `vw_CustomerRevenue` using SUM and GROUP BY.
- [x] Complete Beginner Views Q9: modify `vw_Users` using ALTER VIEW to return selected customer columns.
- [x] Complete Beginner Views Q10: safely drop `vw_KarachiUsers` using DROP VIEW IF EXISTS without affecting the underlying Users table or records.
- [x] Complete Intermediate Views Q11: create `vw_AllCustomerOrders` using LEFT JOIN to retain customers without orders; verify customers with no matching OrderID using `WHERE OrderID IS NULL`.
- [x] Complete Intermediate Views Q12: create `vw_OrderValueCategory` using CASE to classify orders by TotalAmount into High, Medium and Low Value categories.
- [x] Complete Intermediate Views Q13: create `vw_FrequentCustomers` using COUNT and GROUP BY, and use HAVING to return customers with at least two orders.
- [x] Complete Intermediate Views Q14: create `vw_AboveAverageProducts` using a scalar subquery with AVG to identify products priced above the average.
- [x] Complete Intermediate Views Q15: create `vw_HighValueCustomers` using a CTE and `SUM(TotalAmount)` for Completed orders, then filter customers with revenue greater than 50,000.
- [x] Complete Intermediate Views Q16: create `vw_KarachiUsersRestricted` with a Karachi-only filter and `WITH CHECK OPTION` to enforce the filter for inserts or updates made through the View.
- [x] Complete Intermediate Views Q17: create `dbo.vw_ProductSummaryBound` using `WITH SCHEMABINDING` and schema-qualified `dbo.Products` with an explicit column list.
- [x] Complete Intermediate Views Q18: create `vw_LargestCustomerOrder` using a CTE, `MAX(TotalAmount)` and a JOIN to retrieve each customer's highest-value order.
- [x] Complete Intermediate Views Q19: create `vw_CustomerOrderRanking` using `ROW_NUMBER()` and `PARTITION BY UserID` to rank each customer's orders by amount.
- [x] Complete Intermediate Views Q20: inspect `dbo.vw_OrderDetails` with `sp_helptext` and `sys.sql_expression_dependencies`, then query the View.
- [x] Complete Beginner Indexes Q1: inspect `dbo.Users` indexes using `sys.indexes` and `OBJECT_ID()`, identifying the clustered primary-key index `PK_Users` and the unique nonclustered index `UQ_Users_Email`.
- [x] Complete Beginner Indexes Q2: create the nonclustered index `IX_Users_City` on `dbo.Users(City)` and verify its name, type and uniqueness through `sys.indexes`.
- [x] Complete Beginner Indexes Q3: create the nonclustered index `IX_Orders_OrderDate` on `dbo.Orders(OrderDate)` and verify its name, type and uniqueness through `sys.indexes`.
- [x] Complete Beginner Indexes Q4: create the nonclustered index `IX_Orders_OrderStatus` on `dbo.Orders(OrderStatus)` and verify its name, type and uniqueness through `sys.indexes`.
- [x] Complete Beginner Indexes Q5: create `dbo.Usernames`, add the unique nonclustered index `IX_Usernames_Username`, test duplicate-value rejection, and verify the index through `sys.indexes`.
- [x] Complete Beginner Indexes Q6: create the nonclustered composite index `IX_Orders_UserID_OrderDate` on `dbo.Orders(UserID, OrderDate)` and verify it through `sys.indexes`.
- [x] Complete Beginner Indexes Q7: create `dbo.CustomerIndexDemo`, add the clustered index `IX_CustomerIndexDemo_CustomerID` on `CustomerID`, and verify it through `sys.indexes`.
- [x] Complete Beginner Indexes Q8: create the nonclustered covering index `IX_Users_City_Include` on `dbo.Users(City)` with `FirstName`, `LastName` and `Email` as included columns.
- [x] Complete Beginner Indexes Q9: remove `IX_Orders_OrderStatus` from `dbo.Orders` using `DROP INDEX IF EXISTS` and verify its removal through `sys.indexes`.
- [x] Complete Beginner Indexes Q10: retrieve Karachi users and inspect the Actual Execution Plan in SSMS to understand index access methods and the optimiser's cost-based choice.
- [x] Complete Intermediate Indexes Q11: create the filtered nonclustered index `IX_Orders_Pending` on `dbo.Orders(OrderDate)`, include `UserID` and `TotalAmount`, filter to Pending orders, and verify the index through `sys.indexes`.
- [ ] Complete the remaining 9 Intermediate Indexes exercises.
- [ ] Complete 10 Beginner Stored Procedures exercises.
- [ ] Complete 10 Intermediate Stored Procedures exercises.
- [ ] Inspect query execution plans.
- [ ] Upload the remaining completed SQL exercise scripts to GitHub.
- [ ] Update this README as the exercises are implemented and tested.

## Project Objective

The objective is to develop practical SQL Server skills by understanding not only how to write T-SQL statements, but also when and why to use Views, Indexes and Stored Procedures to solve realistic business and database problems.
