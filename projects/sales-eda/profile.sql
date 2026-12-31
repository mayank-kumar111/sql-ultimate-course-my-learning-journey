-- Each result set answers one quality question about the current order grain.
SELECT COUNT(*) AS orders, COUNT(DISTINCT CustomerID) AS buyers,
       MIN(OrderDate) AS first_order, MAX(OrderDate) AS last_order,
       SUM(CAST(Sales AS bigint)) AS recorded_sales,
       COUNT(*) - COUNT(Sales) AS missing_amounts
FROM SalesDB.Sales.Orders;

-- Expose discrepancies at order level so the total can be traced.
SELECT o.OrderID, o.Quantity, p.Price, o.Sales,
       CAST(o.Quantity AS bigint) * p.Price AS implied_amount
FROM SalesDB.Sales.Orders AS o
JOIN SalesDB.Sales.Products AS p ON p.ProductID = o.ProductID
WHERE o.Sales <> CAST(o.Quantity AS bigint) * p.Price
ORDER BY o.OrderID;

-- Check for missing product matches independently of the price comparison.
SELECT COUNT(*) AS unmatched_products
FROM SalesDB.Sales.Orders AS o
LEFT JOIN SalesDB.Sales.Products AS p ON p.ProductID = o.ProductID
WHERE p.ProductID IS NULL;

SELECT OrderID, COUNT(*) AS archive_versions
FROM SalesDB.Sales.OrdersArchive
GROUP BY OrderID
HAVING COUNT(*) > 1
ORDER BY OrderID;
