-- Module 04 | SQL Server | Read-only
-- 04.01 Aggregation with correct decimal average.
SELECT COUNT(*) AS order_count,
       COUNT(Sales) AS non_null_amount_count,
       SUM(CAST(Sales AS bigint)) AS total_recorded_sales,
       AVG(CAST(Sales AS decimal(19,2))) AS average_recorded_sales
FROM SalesDB.Sales.Orders;
-- Fresh seed: order_count = 10, total_recorded_sales = 380, average = 38.

-- 04.02 Group filtering.
SELECT CustomerID, COUNT(*) AS order_count, SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 2
ORDER BY total_sales DESC, CustomerID;

-- 04.03 Window aggregate: preserve the order grain.
SELECT OrderID, CustomerID, Sales,
       SUM(CAST(Sales AS bigint)) OVER (PARTITION BY CustomerID) AS customer_total
FROM SalesDB.Sales.Orders
ORDER BY CustomerID, OrderID;

-- 04.04 Ranking: ROW_NUMBER breaks ties; RANK and DENSE_RANK preserve sales ties.
SELECT OrderID, Sales,
       ROW_NUMBER() OVER (ORDER BY Sales DESC, OrderID) AS row_num,
       RANK() OVER (ORDER BY Sales DESC) AS sales_rank,
       DENSE_RANK() OVER (ORDER BY Sales DESC) AS dense_sales_rank
FROM SalesDB.Sales.Orders
ORDER BY Sales DESC, OrderID;

-- 04.05 Running sum and previous order value (per customer).
SELECT CustomerID, OrderID, OrderDate, Sales,
       SUM(CAST(Sales AS bigint)) OVER (
           PARTITION BY CustomerID ORDER BY OrderDate, OrderID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_sales,
       LAG(Sales) OVER (PARTITION BY CustomerID ORDER BY OrderDate, OrderID) AS previous_sales
FROM SalesDB.Sales.Orders
ORDER BY CustomerID, OrderDate, OrderID;

-- 04.06 Top two current orders per customer.
;WITH RankedOrders AS (
    SELECT OrderID, CustomerID, Sales,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY Sales DESC, OrderID) AS rn
    FROM SalesDB.Sales.Orders
)
SELECT CustomerID, OrderID, Sales, rn
FROM RankedOrders
WHERE rn <= 2
ORDER BY CustomerID, rn;
