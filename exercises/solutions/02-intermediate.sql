-- Intermediate SQL challenges | SQL Server 2016+
-- Reference answers for questions/02-intermediate.md; all statements are read-only.
-- Run one query at a time in SSMS. Expected rows assume original fresh seeds.
-- Expected values in result-column order; NULL is shown as null. Date formatting may differ.

-- I01 | Unmatched orders
-- NOT EXISTS tests absence without NULL-sensitive NOT IN behavior.
-- Expected rows: [[1004,6]]
SELECT o.order_id, o.customer_id
FROM MyDatabase.dbo.orders AS o
WHERE NOT EXISTS (SELECT 1
FROM MyDatabase.dbo.customers AS c
WHERE c.id = o.customer_id)
ORDER BY o.order_id;

-- I02 | Customers without orders
-- LEFT JOIN preserves every customer, and NULL in the non-nullable order key identifies unmatched rows.
-- Expected rows: [[5]]
SELECT c.CustomerID
FROM SalesDB.Sales.Customers AS c
LEFT JOIN SalesDB.Sales.Orders AS o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL
ORDER BY c.CustomerID;

-- I03 | Sales by customer including non-buyers
-- Left join; count the non-null order ID rather than COUNT(*), and use COALESCE on SUM for zero display.
-- Expected rows: [[1,3,110],[2,3,55],[3,3,125],[4,1,90],[5,0,0]]
SELECT c.CustomerID, COUNT(o.OrderID) AS order_count, COALESCE(SUM(CAST(o.Sales AS bigint)),0) AS total_sales
FROM SalesDB.Sales.Customers AS c
LEFT JOIN SalesDB.Sales.Orders AS o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID
ORDER BY c.CustomerID;

-- I04 | Order volume threshold
-- HAVING filters grouped counts, not individual order rows.
-- Expected rows: [[1,3],[2,3],[3,3]]
SELECT CustomerID, COUNT(*) AS order_count
FROM SalesDB.Sales.Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 3
ORDER BY CustomerID;

-- I05 | Sales by product category
-- Start from products and left join orders; aggregate at category grain.
-- Expected rows: [["Accessories",245],["Clothing",135]]
SELECT p.Category, COALESCE(SUM(CAST(o.Sales AS bigint)),0) AS total_sales
FROM SalesDB.Sales.Products AS p
LEFT JOIN SalesDB.Sales.Orders AS o ON o.ProductID = p.ProductID
GROUP BY p.Category
ORDER BY p.Category;

-- I06 | Direct report counts
-- Self-join employees to their reports and count the report primary key.
-- Expected rows: [[1,2],[2,1],[3,1],[4,0],[5,0]]
SELECT m.EmployeeID, COUNT(e.EmployeeID) AS report_count
FROM SalesDB.Sales.Employees AS m
LEFT JOIN SalesDB.Sales.Employees AS e ON e.ManagerID = m.EmployeeID
GROUP BY m.EmployeeID
ORDER BY m.EmployeeID;

-- I07 | Archive ID duplicates
-- GROUP BY and HAVING expose repeated identifiers; repeated snapshots are not necessarily duplicate events.
-- Expected rows: [[4,2],[6,3]]
SELECT OrderID, COUNT(*) AS record_count
FROM SalesDB.Sales.OrdersArchive
GROUP BY OrderID
HAVING COUNT(*) > 1
ORDER BY OrderID;

-- I08 | Current-only identifiers
-- EXCEPT implements set difference and removes duplicates.
-- Expected rows: [[8],[9],[10]]
SELECT OrderID
FROM SalesDB.Sales.Orders
EXCEPT SELECT OrderID
FROM SalesDB.Sales.OrdersArchive
ORDER BY OrderID;

-- I09 | Shipping delay
-- DATEDIFF(day, ...) counts calendar boundaries; both source columns are DATE.
-- Expected rows: [[3,15],[7,12],[8,9]]
SELECT OrderID, DATEDIFF(day, OrderDate, ShipDate) AS delay_days
FROM SalesDB.Sales.Orders
WHERE DATEDIFF(day, OrderDate, ShipDate) > 7
ORDER BY OrderID;

-- I10 | Conditional aggregation
-- SUM of CASE flags computes multiple metrics in one grouped scan.
-- Expected rows: [[5,5]]
SELECT SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) AS delivered_count, SUM(CASE WHEN OrderStatus = 'Shipped' THEN 1 ELSE 0 END) AS shipped_count
FROM SalesDB.Sales.Orders;
