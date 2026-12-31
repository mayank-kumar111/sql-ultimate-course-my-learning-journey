-- Full refresh of the three Phase 6 lab tables. Use a fresh SSMS connection.
IF DB_NAME() <> N'MayankSalesLab' THROW 51000, 'Select MayankSalesLab in SSMS.', 1;
IF @@TRANCOUNT <> 0 THROW 51001, 'Open a fresh query window.', 1;
SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
    -- HOLDLOCK keeps the source reads stable through this transaction.
    SELECT CustomerID, Country INTO #StageCustomer
    FROM SalesDB.Sales.Customers WITH (HOLDLOCK);
    SELECT ProductID, Product, Category INTO #StageProduct
    FROM SalesDB.Sales.Products WITH (HOLDLOCK);
    SELECT OrderID, CustomerID, ProductID, OrderDate, Quantity, Sales
    INTO #StageOrder FROM SalesDB.Sales.Orders WITH (HOLDLOCK);

    IF EXISTS (
        SELECT 1 FROM #StageOrder AS o
        LEFT JOIN #StageCustomer AS c ON c.CustomerID = o.CustomerID
        LEFT JOIN #StageProduct AS p ON p.ProductID = o.ProductID
        WHERE c.CustomerID IS NULL OR p.ProductID IS NULL
    ) THROW 51002, 'An order lacks a matching customer or product. Inspect source keys.', 1;

    DELETE FROM dbo.FactOrder WITH (TABLOCKX);
    DELETE FROM dbo.DimCustomer;
    DELETE FROM dbo.DimProduct;
    INSERT INTO dbo.DimCustomer (CustomerID, Country)
    SELECT CustomerID, Country FROM #StageCustomer;
    INSERT INTO dbo.DimProduct (ProductID, Product, Category)
    SELECT ProductID, Product, Category FROM #StageProduct;
    INSERT INTO dbo.FactOrder (OrderID, CustomerID, ProductID, OrderDate, Quantity, RecordedSales)
    SELECT OrderID, CustomerID, ProductID, OrderDate, Quantity, Sales FROM #StageOrder;

    IF (SELECT COUNT_BIG(*) FROM dbo.FactOrder) <> (SELECT COUNT_BIG(*) FROM #StageOrder)
       OR EXISTS (
          SELECT OrderID, CustomerID, ProductID, OrderDate, Quantity, Sales FROM #StageOrder
          EXCEPT
          SELECT OrderID, CustomerID, ProductID, OrderDate, Quantity, RecordedSales FROM dbo.FactOrder
       ) THROW 51003, 'Fact rows differ from staging.', 1;

    DROP TABLE #StageOrder;
    DROP TABLE #StageProduct;
    DROP TABLE #StageCustomer;
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
