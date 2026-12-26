# Course datasets

The datasets and database scripts originate from [Data With Baraa's SQL Ultimate Course](https://github.com/DataWithBaraa/sql-ultimate-course). Keep the source files unchanged; store experimental outputs separately.

## Database initialization

| Engine | MyDatabase | SalesDB |
| --- | --- | --- |
| SQL Server | [SQL script](sql-server/init-sqlserver-mydatabase.sql) | [SQL script](sql-server/init-sqlserver-salesdb.sql) |
| MySQL | [SQL script](mysql/init-mysql-mydatabase.sql) | [SQL script](mysql/init-mysql-salesdb.sql) |
| PostgreSQL | [SQL script](postgres/init-postgres-mydatabase.sql) | [SQL script](postgres/init-postgres-salesdb.sql) |

SQL Server backups are also present in [sql-server/](sql-server/). Review initialization scripts carefully before running them; database or table recreation may delete existing data. Use only disposable learning databases. See [setup instructions](../docs/SETUP.md).

## SQL Server tables

**MyDatabase** (beginner exercises)

- `dbo.customers`: customer details and scores; primary key `id`.
- `dbo.orders`: order date, customer ID and sales; primary key `order_id`.

**SalesDB** (intermediate and advanced exercises)

| Table (Sales schema) | Contents | Key in setup |
| --- | --- | --- |
| [Customers.csv](Customers.csv) | Customer names, country, score | CustomerID |
| [Employees.csv](Employees.csv) | Employees, departments, salary, manager | EmployeeID |
| [Products.csv](Products.csv) | Product name, category, price | ProductID |
| [Orders.csv](Orders.csv) | Orders, dates, shipping, quantity, sales | OrderID |
| [OrdersArchive.csv](OrdersArchive.csv) | Historical order records | No primary key |

Logical relationships: Orders.CustomerID → Customers.CustomerID; Orders.ProductID → Products.ProductID; Orders.SalesPersonID → Employees.EmployeeID; Employees.ManagerID → Employees.EmployeeID. The supplied SQL Server setup defines primary keys but does not enforce these as foreign keys. Archive order identifiers may repeat.

For the complete SQL Server schema, see the [database architecture guide](../docs/database-architecture/README.md), [data dictionary](../docs/database-architecture/DATA_DICTIONARY.md), and [relationship and data-quality guide](../docs/database-architecture/RELATIONSHIPS_AND_QUALITY.md).

See the [original SalesDB data model](../docs/00_SalesDB_DataModel.png).

These sample tables are useful for joins, aggregation, ranking and data-quality checks. They contain intentional edge cases, so do not silently assume every row is clean.
