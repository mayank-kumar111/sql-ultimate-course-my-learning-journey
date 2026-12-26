-- Advanced SQL challenges | SQL Server 2016+
-- Reference answers for questions/03-advanced.md; all statements are read-only.
-- Run one query at a time in SSMS. Expected rows assume original fresh seeds.
-- Expected values in result-column order; NULL is shown as null. Date formatting may differ.

-- A01 | Second-highest distinct salary
-- DENSE_RANK assigns the same rank to equal salaries; an outer WHERE selects rank two.
-- Expected rows: [[3,75000]]
;WITH Ranked AS (SELECT EmployeeID, Salary, DENSE_RANK() OVER (ORDER BY Salary DESC) AS rk
FROM SalesDB.Sales.Employees
WHERE Salary IS NOT NULL) SELECT EmployeeID, Salary
FROM Ranked
WHERE rk = 2
ORDER BY EmployeeID;

-- A02 | Latest order per customer
-- ROW_NUMBER over each customer makes selection deterministic.
-- Expected rows: [[1,7],[2,9],[3,10],[4,8]]
;WITH Ranked AS (SELECT CustomerID, OrderID, ROW_NUMBER() OVER (PARTITION BY CustomerID
ORDER BY OrderDate DESC, OrderID DESC) AS rn
FROM SalesDB.Sales.Orders
WHERE OrderDate IS NOT NULL AND CustomerID IS NOT NULL) SELECT CustomerID, OrderID
FROM Ranked
WHERE rn = 1
ORDER BY CustomerID;

-- A03 | Monthly sales with running total
-- Aggregate first, then window over monthly rows with explicit ROWS frame.
-- Expected rows: [["2025-01-01",105,105],["2025-02-01",195,300],["2025-03-01",80,380]]
;WITH Monthly AS (SELECT DATEFROMPARTS(YEAR(OrderDate),MONTH(OrderDate),1) AS month_start, SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
WHERE OrderDate IS NOT NULL
GROUP BY DATEFROMPARTS(YEAR(OrderDate),MONTH(OrderDate),1)) SELECT month_start,total_sales,SUM(total_sales) OVER (ORDER BY month_start ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_sales
FROM Monthly
ORDER BY month_start;

-- A04 | Month-over-month change
-- Aggregate by month, then subtract LAG. A calendar spine is needed for truly consecutive months when data has gaps.
-- Expected rows: [["2025-01-01",105,null],["2025-02-01",195,90],["2025-03-01",80,-115]]
;WITH Monthly AS (SELECT DATEFROMPARTS(YEAR(OrderDate),MONTH(OrderDate),1) AS month_start,SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
WHERE OrderDate IS NOT NULL
GROUP BY DATEFROMPARTS(YEAR(OrderDate),MONTH(OrderDate),1)) SELECT month_start,total_sales,total_sales-LAG(total_sales) OVER (ORDER BY month_start) AS sales_change
FROM Monthly
ORDER BY month_start;

-- A05 | Order share of total sales
-- Window SUM retains row grain. Multiply by decimal before dividing; NULLIF handles zero denominators.
-- Expected rows: [[1,2.63],[2,3.95],[3,5.26],[4,15.79],[5,6.58],[6,13.16],[7,7.89],[8,23.68],[9,5.26],[10,15.79]]
SELECT OrderID, ROUND(100.0 * Sales / NULLIF(SUM(CAST(Sales AS bigint)) OVER (),0),2) AS sales_pct
FROM SalesDB.Sales.Orders
ORDER BY OrderID;

-- A06 | Above-average customer spend
-- Aggregate at customer grain; use a scalar subquery over the grouped CTE. Fresh average is 95, not the average order amount.
-- Expected rows: [[1,110],[3,125]]
;WITH Totals AS (SELECT CustomerID,SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID) SELECT CustomerID,total_sales
FROM Totals
WHERE total_sales > (SELECT AVG(CAST(total_sales AS decimal(19,2)))
FROM Totals)
ORDER BY CustomerID;

-- A07 | Most recent archive snapshot
-- Group to detect repeated IDs, then DENSE_RANK by CreationTime. This is snapshot selection, not proof of event identity.
-- Expected rows: [[4,105,"Delivered","2024-04-20T14:50:33"],[6,101,"Delivered","2024-05-12T20:36:55"]]
;WITH Ranked AS (SELECT OrderID,ProductID,OrderStatus,CreationTime,COUNT(*) OVER (PARTITION BY OrderID) AS copies,DENSE_RANK() OVER (PARTITION BY OrderID
ORDER BY CreationTime DESC) AS rk
FROM SalesDB.Sales.OrdersArchive
WHERE OrderID IS NOT NULL AND CreationTime IS NOT NULL) SELECT OrderID,ProductID,OrderStatus,CreationTime
FROM Ranked
WHERE copies > 1 AND rk = 1
ORDER BY OrderID,ProductID,OrderStatus,CreationTime;

-- A08 | Product ranking by category
-- Build product-grain totals first, then DENSE_RANK by category. Joining detail rows without aggregation would rank orders, not products.
-- Expected rows: [["Accessories",101,140],["Clothing",104,75]]
;WITH Totals AS (SELECT p.ProductID,p.Category,COALESCE(SUM(CAST(o.Sales AS bigint)),0) AS total_sales
FROM SalesDB.Sales.Products AS p
LEFT JOIN SalesDB.Sales.Orders AS o ON o.ProductID=p.ProductID
GROUP BY p.ProductID,p.Category), Ranked AS (SELECT ProductID,Category,total_sales,DENSE_RANK() OVER (PARTITION BY Category
ORDER BY total_sales DESC) AS rk
FROM Totals) SELECT Category,ProductID,total_sales
FROM Ranked
WHERE rk=1
ORDER BY Category,ProductID;

-- A09 | Point-in-time features for ML
-- Put filters in LEFT JOIN ON, not WHERE. CreationTime constrains observed availability; historical updates and customer membership at cutoff are not captured, so these are illustrative, not production leakage-proof features.
-- Expected rows: [[1,2,80],[2,1,10],[3,1,15],[4,0,0],[5,0,0]]
SELECT c.CustomerID,COUNT(o.OrderID) AS prior_orders,COALESCE(SUM(CAST(o.Sales AS bigint)),0) AS prior_sales
FROM SalesDB.Sales.Customers AS c
LEFT JOIN SalesDB.Sales.Orders AS o ON o.CustomerID=c.CustomerID AND o.OrderDate < '20250201' AND o.CreationTime < '20250201'
GROUP BY c.CustomerID
ORDER BY c.CustomerID;

-- A10 | Reconcile order totals
-- Group by customer, including NULL, then re-aggregate. Reconcile before joining dimensions to avoid losing unmatched orders.
-- Expected rows: [[10,10,380,380,"PASS"]]
;WITH Detail AS (SELECT COUNT_BIG(*) AS n,SUM(COALESCE(CAST(Sales AS bigint),0)) AS amount
FROM SalesDB.Sales.Orders), Grouped AS (SELECT CustomerID,COUNT_BIG(*) AS n,SUM(COALESCE(CAST(Sales AS bigint),0)) AS amount
FROM SalesDB.Sales.Orders
GROUP BY CustomerID), RollupTotals AS (SELECT COALESCE(SUM(n),0) AS n,COALESCE(SUM(amount),0) AS amount
FROM Grouped) SELECT d.n AS detail_count,r.n AS grouped_count,COALESCE(d.amount,0) AS detail_sales,r.amount AS grouped_sales,CASE WHEN d.n=r.n AND COALESCE(d.amount,0)=r.amount THEN 'PASS' ELSE 'FAIL' END AS reconciliation
FROM Detail AS d
CROSS JOIN RollupTotals AS r;
