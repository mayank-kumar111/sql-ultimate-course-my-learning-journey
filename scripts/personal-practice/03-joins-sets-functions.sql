-- Module 03 | SQL Server | Read-only
-- 03.01 Inner join: order-level result across matched customers.
SELECT o.OrderID, c.FirstName, o.Sales
FROM SalesDB.Sales.Orders AS o
INNER JOIN SalesDB.Sales.Customers AS c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;

-- 03.02 Left join: keep customers even if they have no orders.
SELECT c.CustomerID, c.FirstName, o.OrderID
FROM SalesDB.Sales.Customers AS c
LEFT JOIN SalesDB.Sales.Orders AS o ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;

-- 03.03 Anti-join: customers without a matching order.
SELECT c.CustomerID, c.FirstName
FROM SalesDB.Sales.Customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM SalesDB.Sales.Orders AS o WHERE o.CustomerID = c.CustomerID
)
ORDER BY c.CustomerID;

-- 03.04 Self join: employee and manager names.
SELECT e.EmployeeID, e.FirstName AS employee, m.FirstName AS manager
FROM SalesDB.Sales.Employees AS e
LEFT JOIN SalesDB.Sales.Employees AS m ON m.EmployeeID = e.ManagerID
ORDER BY e.EmployeeID;

-- 03.05 UNION ALL keeps every record (fresh seed: 20 rows); UNION removes identical projected rows.
SELECT OrderID, 'Current' AS source_name FROM SalesDB.Sales.Orders
UNION ALL
SELECT OrderID, 'Archive' FROM SalesDB.Sales.OrdersArchive
ORDER BY source_name, OrderID;

SELECT OrderID FROM SalesDB.Sales.Orders
UNION
SELECT OrderID FROM SalesDB.Sales.OrdersArchive
ORDER BY OrderID;

-- 03.06 Set difference: identifier comparison only, not event deduplication.
SELECT OrderID FROM SalesDB.Sales.Orders
EXCEPT
SELECT OrderID FROM SalesDB.Sales.OrdersArchive
ORDER BY OrderID;

-- 03.07 String, NULL handling and CASE.
SELECT CustomerID, LTRIM(RTRIM(FirstName)) AS clean_first_name,
       CONCAT(FirstName, ' ', COALESCE(LastName, '')) AS display_name,
       CASE WHEN Score IS NULL THEN 'Unknown'
            WHEN Score >= 500 THEN 'High' ELSE 'Other' END AS score_group
FROM SalesDB.Sales.Customers
ORDER BY CustomerID;

-- 03.08 Dates, numeric conversion and arithmetic.
SELECT OrderID, DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS month_start,
       DATEDIFF(day, OrderDate, ShipDate) AS shipping_days,
       ROUND(CAST(Sales AS decimal(19,2)) / NULLIF(Quantity, 0), 2) AS sales_per_unit
FROM SalesDB.Sales.Orders
ORDER BY OrderID;

SELECT TRY_CONVERT(int, 'not a number') AS invalid_input_result; -- NULL
