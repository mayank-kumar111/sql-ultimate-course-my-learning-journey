-- Compare observed months using the recorded amount at current-order grain.
WITH Monthly AS (
    SELECT YEAR(OrderDate) AS yr, MONTH(OrderDate) AS mo,
           COUNT(*) AS orders, SUM(CAST(Sales AS bigint)) AS sales
    FROM SalesDB.Sales.Orders
    WHERE OrderDate IS NOT NULL
    GROUP BY YEAR(OrderDate), MONTH(OrderDate)
)
SELECT yr, mo, orders, sales,
       sales - LAG(sales) OVER (ORDER BY yr, mo) AS change_since_previous_observation
FROM Monthly
ORDER BY yr, mo;

-- Segment every registered customer by order count in the current extract.
WITH Frequency AS (
    SELECT c.CustomerID, COUNT(o.OrderID) AS orders
    FROM SalesDB.Sales.Customers AS c
    LEFT JOIN SalesDB.Sales.Orders AS o ON o.CustomerID = c.CustomerID
    GROUP BY c.CustomerID
)
SELECT CASE WHEN orders = 0 THEN 'No orders'
            WHEN orders = 1 THEN 'One order' ELSE 'Repeat buyer' END AS segment,
       COUNT(*) AS customers
FROM Frequency
GROUP BY CASE WHEN orders = 0 THEN 'No orders'
              WHEN orders = 1 THEN 'One order' ELSE 'Repeat buyer' END
ORDER BY segment;

-- Compare products at the same grain, retaining ties and unsold products.
WITH ProductTotals AS (
    SELECT p.Category, p.ProductID, p.Product,
           COALESCE(SUM(CAST(o.Sales AS bigint)), 0) AS sales
    FROM SalesDB.Sales.Products AS p
    LEFT JOIN SalesDB.Sales.Orders AS o ON o.ProductID = p.ProductID
    GROUP BY p.Category, p.ProductID, p.Product
), Ranked AS (
    SELECT Category, ProductID, Product, sales,
           DENSE_RANK() OVER (PARTITION BY Category ORDER BY sales DESC) AS position
    FROM ProductTotals
)
SELECT Category, ProductID, Product, sales
FROM Ranked WHERE position = 1
ORDER BY Category, ProductID;
