-- Module 05 | SQL Server | Read-only course queries and session-local temporary table
-- 05.01 Scalar subquery: orders above the average.
SELECT OrderID, Sales
FROM SalesDB.Sales.Orders
WHERE Sales > (SELECT AVG(CAST(Sales AS decimal(19,2))) FROM SalesDB.Sales.Orders)
ORDER BY Sales DESC, OrderID;

-- 05.02 Correlated EXISTS: customers with at least one delivered order.
SELECT c.CustomerID, c.FirstName
FROM SalesDB.Sales.Customers AS c
WHERE EXISTS (
    SELECT 1 FROM SalesDB.Sales.Orders AS o
    WHERE o.CustomerID = c.CustomerID AND o.OrderStatus = 'Delivered'
)
ORDER BY c.CustomerID;

-- 05.03 CTE for a reusable logical query within one statement.
;WITH CustomerSales AS (
    SELECT CustomerID, SUM(CAST(Sales AS bigint)) AS total_sales
    FROM SalesDB.Sales.Orders
    GROUP BY CustomerID
)
SELECT c.CustomerID, c.FirstName, s.total_sales
FROM SalesDB.Sales.Customers AS c
JOIN CustomerSales AS s ON s.CustomerID = c.CustomerID
ORDER BY s.total_sales DESC, c.CustomerID;

-- 05.04 Store a result for reuse across statements.
DROP TABLE IF EXISTS #SqlJourneyProductSales;
SELECT ProductID, COUNT(*) AS order_count, SUM(CAST(Sales AS bigint)) AS total_sales
INTO #SqlJourneyProductSales
FROM SalesDB.Sales.Orders
GROUP BY ProductID;

SELECT p.Product, s.order_count, s.total_sales
FROM #SqlJourneyProductSales AS s
JOIN SalesDB.Sales.Products AS p ON p.ProductID = s.ProductID
ORDER BY s.total_sales DESC, p.ProductID;
SELECT SUM(total_sales) AS reconciled_sales FROM #SqlJourneyProductSales; -- fresh seed: 380
DROP TABLE #SqlJourneyProductSales;

-- 05.05 Parameterize values (do not concatenate user input into SQL).
DECLARE @MinimumSales int = 30;
EXEC sys.sp_executesql
    N'SELECT OrderID, Sales FROM SalesDB.Sales.Orders WHERE Sales >= @MinSales ORDER BY OrderID;',
    N'@MinSales int',
    @MinSales = @MinimumSales;
