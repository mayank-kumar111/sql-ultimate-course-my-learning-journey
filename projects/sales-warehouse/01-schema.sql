-- Run once in the empty MayankSalesLab database from a fresh SSMS connection.
IF DB_NAME() <> N'MayankSalesLab' THROW 51000, 'Select MayankSalesLab in SSMS.', 1;
IF @@TRANCOUNT <> 0 THROW 51001, 'Open a fresh query window.', 1;
SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
    CREATE TABLE dbo.DimCustomer (
        CustomerID int PRIMARY KEY,
        Country varchar(50) NULL
    );
    CREATE TABLE dbo.DimProduct (
        ProductID int PRIMARY KEY,
        Product varchar(50) NULL,
        Category varchar(50) NULL
    );
    CREATE TABLE dbo.FactOrder (
        OrderID int PRIMARY KEY,
        CustomerID int NOT NULL REFERENCES dbo.DimCustomer(CustomerID),
        ProductID int NOT NULL REFERENCES dbo.DimProduct(ProductID),
        OrderDate date NULL,
        Quantity int NULL,
        RecordedSales int NULL
    );
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
