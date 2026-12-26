-- Module 06 | SQL Server | Read-only course queries; session-local index demo
-- 06.01 Sargable date predicate: range instead of a function on OrderDate.
SELECT OrderID, OrderDate, Sales
FROM SalesDB.Sales.Orders
WHERE OrderDate >= '20250101' AND OrderDate < '20250201'
ORDER BY OrderDate, OrderID;

-- 06.02 Compare plans in SSMS (Include Actual Execution Plan).
-- Tiny course data is not a useful performance benchmark.
DROP TABLE IF EXISTS #SqlJourneyOrderIndex;
SELECT OrderID, CustomerID, OrderDate, Sales
INTO #SqlJourneyOrderIndex
FROM SalesDB.Sales.Orders;

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT OrderID, Sales FROM #SqlJourneyOrderIndex
WHERE CustomerID = 1 AND OrderDate >= '20250101' AND OrderDate < '20250201';

CREATE INDEX IX_SqlJourney_Customer_Date
ON #SqlJourneyOrderIndex (CustomerID, OrderDate) INCLUDE (OrderID, Sales);

SELECT OrderID, Sales FROM #SqlJourneyOrderIndex
WHERE CustomerID = 1 AND OrderDate >= '20250101' AND OrderDate < '20250201';

SET STATISTICS TIME OFF;
SET STATISTICS IO OFF;
DROP TABLE #SqlJourneyOrderIndex;

-- 06.03 Data quality profile.
SELECT COUNT(*) AS order_count,
       COUNT(*) - COUNT(CustomerID) AS missing_customer_ids,
       COUNT(*) - COUNT(Sales) AS missing_sales_values,
       COUNT(*) - COUNT(OrderDate) AS missing_order_dates
FROM SalesDB.Sales.Orders;

-- 06.04 Archive records may repeat order IDs; inspect rather than delete.
SELECT OrderID, COUNT(*) AS records_per_id
FROM SalesDB.Sales.OrdersArchive
GROUP BY OrderID
HAVING COUNT(*) > 1
ORDER BY OrderID;

-- 06.05 Monthly recorded sales, current orders only.
SELECT DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1) AS month_start,
       COUNT(*) AS order_count,
       SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
WHERE OrderDate IS NOT NULL
GROUP BY DATEFROMPARTS(YEAR(OrderDate), MONTH(OrderDate), 1)
ORDER BY month_start;
