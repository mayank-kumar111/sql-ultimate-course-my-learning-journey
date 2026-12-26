-- Module 01 | SQL Server | Read-only
-- Requires MyDatabase initialized from the supplied course SQL script.
-- 01.01 Inspect the sample row counts. Fresh seed: 5 customers, 4 orders.
SELECT COUNT(*) AS customer_count FROM MyDatabase.dbo.customers;
SELECT COUNT(*) AS order_count FROM MyDatabase.dbo.orders;

-- 01.02 Projection and deterministic sorting.
SELECT id, first_name, country, score
FROM MyDatabase.dbo.customers
ORDER BY id;

-- 01.03 Filter and combine conditions.
SELECT id, first_name, score
FROM MyDatabase.dbo.customers
WHERE score >= 500 AND country IN ('USA', 'Germany')
ORDER BY score DESC, id;

-- 01.04 Distinct countries in the supplied sample.
SELECT DISTINCT country
FROM MyDatabase.dbo.customers
ORDER BY country;

-- 01.05 TOP with explicit tie-breaker.
SELECT TOP (3) id, first_name, score
FROM MyDatabase.dbo.customers
WHERE score IS NOT NULL
ORDER BY score DESC, id;

-- 01.06 Date filter using a half-open interval.
SELECT order_id, customer_id, order_date, sales
FROM MyDatabase.dbo.orders
WHERE order_date >= '20210101' AND order_date < '20220101'
ORDER BY order_date, order_id;
