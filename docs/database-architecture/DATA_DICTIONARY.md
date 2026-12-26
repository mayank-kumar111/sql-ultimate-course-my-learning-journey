# SQL Server data dictionary

Generated documentation based on the supplied SQL Server CREATE TABLE definitions. Nullability reflects the declarations (primary keys are non-null). DATETIME2 without an explicit fractional-second precision uses SQL Server's default scale of 7. No foreign keys, CHECK constraints, or DEFAULT constraints are declared for these sample tables. The six primary keys are the only declared keys; do not infer business rules from column names alone.

## MyDatabase.dbo.customers

Primary key: `id`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `id` | `INT` | No | PK | Customer identifier |
| `first_name` | `VARCHAR(50)` | No | — | Given name; may have leading whitespace |
| `country` | `VARCHAR(50)` | Yes | — | Country label |
| `score` | `INT` | Yes | — | Customer score; distinguish zero from NULL |

## MyDatabase.dbo.orders

Primary key: `order_id`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `order_id` | `INT` | No | PK | Order identifier |
| `customer_id` | `INT` | No | — | Logical customer reference; non-NULL does not guarantee a match |
| `order_date` | `DATE` | Yes | — | Order date |
| `sales` | `INT` | Yes | — | Recorded sales; currency unspecified |

## SalesDB.Sales.Customers

Primary key: `CustomerID`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `CustomerID` | `INT` | No | PK | Customer identifier |
| `FirstName` | `VARCHAR(50)` | Yes | — | Given name |
| `LastName` | `VARCHAR(50)` | Yes | — | Family name |
| `Country` | `VARCHAR(50)` | Yes | — | Country label |
| `Score` | `INT` | Yes | — | Customer score |

## SalesDB.Sales.Employees

Primary key: `EmployeeID`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `EmployeeID` | `INT` | No | PK | Employee identifier |
| `FirstName` | `VARCHAR(50)` | Yes | — | Given name |
| `LastName` | `VARCHAR(50)` | Yes | — | Family name |
| `Department` | `VARCHAR(50)` | Yes | — | Department label |
| `BirthDate` | `DATE` | Yes | — | Birth date |
| `Gender` | `CHAR(1)` | Yes | — | Gender code as supplied |
| `Salary` | `INT` | Yes | — | Salary; currency and payment period unspecified |
| `ManagerID` | `INT` | Yes | — | Logical manager reference; nullable |

## SalesDB.Sales.Products

Primary key: `ProductID`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `ProductID` | `INT` | No | PK | Product identifier |
| `Product` | `VARCHAR(50)` | Yes | — | Product name |
| `Category` | `VARCHAR(50)` | Yes | — | Product category |
| `Price` | `INT` | Yes | — | Listed price; currency unspecified |

## SalesDB.Sales.Orders

Primary key: `OrderID`.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `OrderID` | `INT` | No | PK | Current order identifier |
| `ProductID` | `INT` | Yes | — | Logical product reference |
| `CustomerID` | `INT` | Yes | — | Logical customer reference |
| `SalesPersonID` | `INT` | Yes | — | Logical salesperson employee reference |
| `OrderDate` | `DATE` | Yes | — | Order date |
| `ShipDate` | `DATE` | Yes | — | Ship date |
| `OrderStatus` | `VARCHAR(50)` | Yes | — | Status as supplied |
| `ShipAddress` | `VARCHAR(255)` | Yes | — | Shipping address |
| `BillAddress` | `VARCHAR(255)` | Yes | — | Billing address; NULL and empty strings possible |
| `Quantity` | `INT` | Yes | — | Recorded quantity; zero is possible |
| `Sales` | `INT` | Yes | — | Recorded sales; not necessarily quantity × list price |
| `CreationTime` | `DATETIME2` | Yes | — | Record creation timestamp; time zone unspecified |

## SalesDB.Sales.OrdersArchive

No primary key is declared; multiple rows may share OrderID.

| Column | SQL type | Nullable | Key | Meaning |
| --- | --- | --- | --- | --- |
| `OrderID` | `INT` | Yes | — | Historical order ID; may repeat |
| `ProductID` | `INT` | Yes | — | Logical product reference |
| `CustomerID` | `INT` | Yes | — | Logical customer reference |
| `SalesPersonID` | `INT` | Yes | — | Logical salesperson employee reference |
| `OrderDate` | `DATE` | Yes | — | Historical order date |
| `ShipDate` | `DATE` | Yes | — | Historical ship date |
| `OrderStatus` | `VARCHAR(50)` | Yes | — | Historical order status |
| `ShipAddress` | `VARCHAR(255)` | Yes | — | Historical shipping address |
| `BillAddress` | `VARCHAR(255)` | Yes | — | Historical billing address |
| `Quantity` | `INT` | Yes | — | Recorded historical quantity |
| `Sales` | `INT` | Yes | — | Recorded historical sales |
| `CreationTime` | `DATETIME2` | Yes | — | Snapshot creation timestamp; not a declared unique key |

Source: [MyDatabase setup](../../datasets/sql-server/init-sqlserver-mydatabase.sql) and [SalesDB setup](../../datasets/sql-server/init-sqlserver-salesdb.sql). See [relationships and quality](RELATIONSHIPS_AND_QUALITY.md) for logical joins and caveats.
