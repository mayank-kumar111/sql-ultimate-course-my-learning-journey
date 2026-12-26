-- Read-only SQL Server schema and sample-data audit.
-- Requires fresh course MyDatabase and SalesDB (see ../SETUP.md).
-- Run in SSMS as a user able to view the course tables and metadata.
-- Expected counts describe the original initialization, not an altered database.
-- Metadata visibility depends on user permissions.

-- 1. Inventory: expected 2 tables in MyDatabase.dbo; 5 in SalesDB.Sales.
SELECT 'MyDatabase' AS database_name, s.name AS schema_name, t.name AS table_name,
       COUNT(c.column_id) AS column_count
FROM MyDatabase.sys.tables AS t
JOIN MyDatabase.sys.schemas AS s ON s.schema_id=t.schema_id
JOIN MyDatabase.sys.columns AS c ON c.object_id=t.object_id
WHERE s.name='dbo' AND t.name IN ('customers','orders')
GROUP BY s.name,t.name
UNION ALL
SELECT 'SalesDB',s.name,t.name,COUNT(c.column_id)
FROM SalesDB.sys.tables AS t
JOIN SalesDB.sys.schemas AS s ON s.schema_id=t.schema_id
JOIN SalesDB.sys.columns AS c ON c.object_id=t.object_id
WHERE s.name='Sales' AND t.name IN ('Customers','Employees','Products','Orders','OrdersArchive')
GROUP BY s.name,t.name
ORDER BY database_name,schema_name,table_name;

-- 2. Primary keys: expected 2 and 4, respectively.
SELECT 'MyDatabase' AS database_name, s.name AS schema_name, t.name AS table_name,
       k.name AS primary_key_name
FROM MyDatabase.sys.key_constraints AS k
JOIN MyDatabase.sys.tables AS t ON t.object_id=k.parent_object_id
JOIN MyDatabase.sys.schemas AS s ON s.schema_id=t.schema_id
WHERE k.type='PK' AND s.name='dbo' AND t.name IN ('customers','orders')
UNION ALL
SELECT 'SalesDB',s.name,t.name,k.name
FROM SalesDB.sys.key_constraints AS k
JOIN SalesDB.sys.tables AS t ON t.object_id=k.parent_object_id
JOIN SalesDB.sys.schemas AS s ON s.schema_id=t.schema_id
WHERE k.type='PK' AND s.name='Sales' AND t.name IN ('Customers','Employees','Products','Orders','OrdersArchive')
ORDER BY database_name,schema_name,table_name;

-- 3. Foreign keys declared on course tables: expected zero rows.
SELECT 'MyDatabase' AS database_name, s.name AS schema_name,t.name AS table_name,f.name AS foreign_key_name
FROM MyDatabase.sys.foreign_keys AS f
JOIN MyDatabase.sys.tables AS t ON t.object_id=f.parent_object_id
JOIN MyDatabase.sys.schemas AS s ON s.schema_id=t.schema_id
WHERE s.name='dbo' AND t.name IN ('customers','orders')
UNION ALL
SELECT 'SalesDB',s.name,t.name,f.name
FROM SalesDB.sys.foreign_keys AS f
JOIN SalesDB.sys.tables AS t ON t.object_id=f.parent_object_id
JOIN SalesDB.sys.schemas AS s ON s.schema_id=t.schema_id
WHERE s.name='Sales' AND t.name IN ('Customers','Employees','Products','Orders','OrdersArchive')
ORDER BY database_name,schema_name,table_name;

-- 4. Seed checks: all PASS on unmodified initialized databases.
-- A DIFF indicates a difference from the sample baseline, not necessarily invalid data.
;WITH Observations AS (
    SELECT '01 MyDatabase customers' AS check_name,COUNT_BIG(*) AS actual_value,CAST(5 AS bigint) AS expected_value FROM MyDatabase.dbo.customers
    UNION ALL SELECT '02 MyDatabase orders',COUNT_BIG(*),4 FROM MyDatabase.dbo.orders
    UNION ALL SELECT '03 SalesDB customers',COUNT_BIG(*),5 FROM SalesDB.Sales.Customers
    UNION ALL SELECT '04 SalesDB employees',COUNT_BIG(*),5 FROM SalesDB.Sales.Employees
    UNION ALL SELECT '05 SalesDB products',COUNT_BIG(*),5 FROM SalesDB.Sales.Products
    UNION ALL SELECT '06 SalesDB current orders',COUNT_BIG(*),10 FROM SalesDB.Sales.Orders
    UNION ALL SELECT '07 SalesDB archive records',COUNT_BIG(*),10 FROM SalesDB.Sales.OrdersArchive
    UNION ALL SELECT '08 Orphan beginner orders',COUNT_BIG(*),1
        FROM MyDatabase.dbo.orders AS o
        WHERE NOT EXISTS (SELECT 1 FROM MyDatabase.dbo.customers AS c WHERE c.id=o.customer_id)
    UNION ALL SELECT '09 Beginner customers without orders',COUNT_BIG(*),2
        FROM MyDatabase.dbo.customers AS c
        WHERE NOT EXISTS (SELECT 1 FROM MyDatabase.dbo.orders AS o WHERE o.customer_id=c.id)
    UNION ALL SELECT '10 Sales customers without orders',COUNT_BIG(*),1
        FROM SalesDB.Sales.Customers AS c
        WHERE NOT EXISTS (SELECT 1 FROM SalesDB.Sales.Orders AS o WHERE o.CustomerID=c.CustomerID)
    UNION ALL SELECT '11 Products without orders',COUNT_BIG(*),1
        FROM SalesDB.Sales.Products AS p
        WHERE NOT EXISTS (SELECT 1 FROM SalesDB.Sales.Orders AS o WHERE o.ProductID=p.ProductID)
    UNION ALL SELECT '12 Missing customer scores',COUNT_BIG(*),1
        FROM SalesDB.Sales.Customers WHERE Score IS NULL
    UNION ALL SELECT '13 Repeated archive IDs',COUNT_BIG(*),2
        FROM (SELECT OrderID FROM SalesDB.Sales.OrdersArchive WHERE OrderID IS NOT NULL GROUP BY OrderID HAVING COUNT_BIG(*)>1) AS repeated_ids
    UNION ALL SELECT '14 Distinct archive IDs',COUNT_BIG(DISTINCT OrderID),7 FROM SalesDB.Sales.OrdersArchive
    UNION ALL SELECT '15 Zero quantity orders',COUNT_BIG(*),1 FROM SalesDB.Sales.Orders WHERE Quantity=0
    UNION ALL SELECT '16 Recorded sales mismatch',COUNT_BIG(*),2
        FROM SalesDB.Sales.Orders AS o
        JOIN SalesDB.Sales.Products AS p ON p.ProductID=o.ProductID
        WHERE CAST(o.Quantity AS bigint)*CAST(p.Price AS bigint)<>o.Sales
    UNION ALL SELECT '17 Current recorded sales',SUM(CAST(Sales AS bigint)),380 FROM SalesDB.Sales.Orders
)
SELECT check_name, actual_value, expected_value,
       CASE WHEN actual_value=expected_value THEN 'PASS' ELSE 'DIFF' END AS result
FROM Observations
ORDER BY check_name;
