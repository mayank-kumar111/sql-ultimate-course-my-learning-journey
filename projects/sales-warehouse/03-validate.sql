IF DB_NAME() <> N'MayankSalesLab' THROW 51000, 'Select MayankSalesLab in SSMS.', 1;

-- On the fresh course seed expect 5 customers, 5 products, 10 orders, 380 sales.
SELECT (SELECT COUNT(*) FROM dbo.DimCustomer) AS customers,
       (SELECT COUNT(*) FROM dbo.DimProduct) AS products,
       COUNT(*) AS orders, SUM(CAST(RecordedSales AS bigint)) AS sales
FROM dbo.FactOrder;

SELECT p.Category, COUNT(*) AS orders, SUM(CAST(f.RecordedSales AS bigint)) AS sales
FROM dbo.FactOrder AS f
JOIN dbo.DimProduct AS p ON p.ProductID = f.ProductID
GROUP BY p.Category
ORDER BY p.Category;
