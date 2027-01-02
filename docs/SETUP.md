# Local setup (SQL Server & SSMS)

The primary course scripts use SQL Server (T-SQL). Use a dedicated local learning instance, not a shared or production server.

## 1. Install tools

- [SQL Server Express](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)
- [SQL Server Management Studio (SSMS)](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms)
- [Git](https://git-scm.com/downloads) (optional if downloading a ZIP)

## 2. Obtain the repository

```powershell
git clone https://github.com/mayank-kumar111/sql-ultimate-course-my-learning-journey.git
cd sql-ultimate-course-my-learning-journey
```

Alternatively download it using GitHub's Code > Download ZIP.

## 3. Connect and initialize your learning databases

1. Open SSMS and connect to your own local SQL Server instance (often `.\SQLEXPRESS` for Express with the default named instance). Use the applicable authentication for your installation.
2. Read the script before executing it. Verify that the instance is your disposable learning environment.
3. Open [init-sqlserver-mydatabase.sql](../datasets/sql-server/init-sqlserver-mydatabase.sql) and execute it only if it is safe to recreate MyDatabase.
4. Open [init-sqlserver-salesdb.sql](../datasets/sql-server/init-sqlserver-salesdb.sql) and execute it only if it is safe to recreate SalesDB.
5. Refresh the Databases node in Object Explorer.

**Warning:** Both initialization scripts drop and recreate their named database if it already exists, deleting existing data. Back up any data you need and never run them blindly. The provided `.bak` files are an alternative restore method; do not restore over an existing database you care about.

## 4. Verify the fresh setup

Run these read-only checks in SSMS:

```sql
USE MyDatabase;
SELECT COUNT(*) AS customer_count FROM dbo.customers; -- expected: 5
SELECT COUNT(*) AS order_count FROM dbo.orders;       -- expected: 4

USE SalesDB;
SELECT COUNT(*) AS customer_count FROM Sales.Customers; -- expected: 5
SELECT COUNT(*) AS product_count FROM Sales.Products;   -- expected: 5
SELECT COUNT(*) AS order_count FROM Sales.Orders;       -- expected: 10
SELECT COUNT(*) AS archive_count FROM Sales.OrdersArchive; -- expected: 10
```

Expected counts are derived from the supplied initialization scripts, before any exercises change the data.

## 5. Start practising

Start with [SELECT queries](../scripts/01_Query_Data_SELECT.sql) in MyDatabase. Choose the correct database for each example: unqualified beginner tables generally belong to MyDatabase; Sales.* tables belong to SalesDB. Some course files combine examples from both.

Read and run individual examples rather than executing every statement together. Some intentionally demonstrate errors, create/drop objects or update sample data. Reset only your disposable practice database if needed.

For other database engines, see [dataset documentation](../datasets/README.md). MySQL and PostgreSQL initialization scripts are included, but the T-SQL course examples are not all portable.

## 6. Complete the repository verification

Use the [final review and native SQL Server acceptance checklist](FINAL_REVIEW.md) to run the architecture audit, practice scripts, coding challenges and portfolio projects in order. Record actual output before checking off learning milestones.
