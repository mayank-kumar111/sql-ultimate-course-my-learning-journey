-- Beginner SQL challenges | SQL Server 2016+
-- Reference answers for questions/01-beginner.md; all statements are read-only.
-- Run one query at a time in SSMS. Expected rows assume original fresh seeds.
-- Expected values in result-column order; NULL is shown as null. Date formatting may differ.

-- B01 | Filter high-scoring customers
-- WHERE evaluates the score before sorting.
-- Expected rows: [[2,900],[3,750]]
SELECT id, score
FROM MyDatabase.dbo.customers
WHERE score > 500
ORDER BY score DESC, id;

-- B02 | Normalize names
-- LTRIM and RTRIM remove edge spaces without modifying source rows.
-- Expected rows: [[1,"Maria"],[2,"John"],[3,"Georg"],[4,"Martin"],[5,"Peter"]]
SELECT id, LTRIM(RTRIM(first_name)) AS clean_name
FROM MyDatabase.dbo.customers
ORDER BY id;

-- B03 | Unique markets
-- DISTINCT applies to the selected country column.
-- Expected rows: [["Germany"],["UK"],["USA"]]
SELECT DISTINCT country
FROM MyDatabase.dbo.customers
ORDER BY country;

-- B04 | Top two highest scores
-- TOP requires ORDER BY for a reproducible choice.
-- Expected rows: [[2,900],[3,750]]
SELECT TOP (2) id, score
FROM MyDatabase.dbo.customers
ORDER BY score DESC, id;

-- B05 | Score categories
-- CASE checks the missing value before thresholds.
-- Expected rows: [[1,"Low"],[2,"High"],[3,"High"],[4,"High"],[5,"Low"]]
SELECT id, CASE WHEN score IS NULL THEN 'Unknown' WHEN score >= 500 THEN 'High' ELSE 'Low' END AS score_group
FROM MyDatabase.dbo.customers
ORDER BY id;

-- B06 | Orders in February 2025
-- Use a half-open date range, which also works for datetime values.
-- Expected rows: [[5,25],[6,50],[7,30],[8,90]]
SELECT OrderID, Sales
FROM SalesDB.Sales.Orders
WHERE OrderDate >= '20250201' AND OrderDate < '20250301'
ORDER BY OrderID;

-- B07 | Missing customer scores
-- IS NULL tests missingness; score = NULL would not work.
-- Expected rows: [[5]]
SELECT CustomerID
FROM SalesDB.Sales.Customers
WHERE Score IS NULL
ORDER BY CustomerID;

-- B08 | Order status counts
-- GROUP BY creates one result per status; COUNT(*) counts rows.
-- Expected rows: [["Delivered",5],["Shipped",5]]
SELECT OrderStatus, COUNT(*) AS order_count
FROM SalesDB.Sales.Orders
GROUP BY OrderStatus
ORDER BY OrderStatus;

-- B09 | Total and average sales
-- Cast before averaging to retain fractional precision; SUM of bigint protects against common integer overflow.
-- Expected rows: [[10,380,38]]
SELECT COUNT(*) AS order_count, SUM(CAST(Sales AS bigint)) AS total_sales, AVG(CAST(Sales AS decimal(19,2))) AS average_sales
FROM SalesDB.Sales.Orders;

-- B10 | Zero quantity
-- Zero is a valid stored numeric value distinct from NULL; do not discard the discrepancy silently.
-- Expected rows: [[10,0,60]]
SELECT OrderID, Quantity, Sales
FROM SalesDB.Sales.Orders
WHERE Quantity = 0
ORDER BY OrderID;
