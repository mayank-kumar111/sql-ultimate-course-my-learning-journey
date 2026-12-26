# Relationships, grain and data quality

## Logical join map

None of the relationships below are enforced by a FOREIGN KEY constraint in the supplied SQL Server setup. All parent keys below are declared primary keys, so a non-NULL child reference can match at most one parent. A parent can match many child rows, and missing matches are possible even when the child column is NOT NULL.

| Database | Parent key | Child reference | Child nullable? |
| --- | --- | --- | --- |
| MyDatabase | dbo.customers.id | dbo.orders.customer_id | No |
| SalesDB | Sales.Customers.CustomerID | Sales.Orders.CustomerID | Yes |
| SalesDB | Sales.Products.ProductID | Sales.Orders.ProductID | Yes |
| SalesDB | Sales.Employees.EmployeeID | Sales.Orders.SalesPersonID | Yes |
| SalesDB | Sales.Employees.EmployeeID | Sales.Employees.ManagerID | Yes |
| SalesDB | Sales.Customers.CustomerID | Sales.OrdersArchive.CustomerID | Yes |
| SalesDB | Sales.Products.ProductID | Sales.OrdersArchive.ProductID | Yes |
| SalesDB | Sales.Employees.EmployeeID | Sales.OrdersArchive.SalesPersonID | Yes |

These are proposed join predicates from the shared identifier meanings, not guaranteed referential rules. OrdersArchive is archival data and current dimension attributes may not represent historical attributes. Never assume OrderID alone identifies a shared event across current and archive tables.

## Data grain and fresh seed counts

| Table | Grain | Rows |
| --- | --- | ---: |
| MyDatabase.dbo.customers | One row per declared customer ID | 5 |
| MyDatabase.dbo.orders | One row per declared order ID | 4 |
| SalesDB.Sales.Customers | One row per declared customer ID | 5 |
| SalesDB.Sales.Employees | One row per declared employee ID | 5 |
| SalesDB.Sales.Products | One row per declared product ID | 5 |
| SalesDB.Sales.Orders | One row per declared current order ID | 10 |
| SalesDB.Sales.OrdersArchive | One archived record, not necessarily one unique order | 10 |

## Seed-data edge cases

| Observation | Expected on a fresh seed | Implication |
| --- | --- | --- |
| MyDatabase orphan customer reference | 1 order (1004, customer ID 6) | INNER JOIN loses that order |
| MyDatabase customers with no orders | 2 (IDs 4, 5) | LEFT JOIN retains non-buyers |
| SalesDB customers with no current orders | 1 (ID 5) | Count OrderID, not COUNT(*) after LEFT JOIN |
| SalesDB products with no current orders | 1 (ID 103) | Zero-order product may matter in a product report |
| SalesDB missing customer scores | 1 (ID 5) | Do not replace missing with zero automatically |
| Archive order IDs repeated | 2 IDs (4 and 6); 7 distinct IDs over 10 records | Repeated IDs may be different snapshots |
| Current orders with zero quantity | 1 (ID 10) | Guard division by zero |
| Current sales not equal to quantity × listed price | 2 orders (IDs 8, 10) | Use recorded Sales or specify a reconciliation policy |
| Current recorded sales | 380 across 10 orders | Validate grouped totals against this baseline |

Currency, tax treatment, discounts, unit price history and timestamp time zone are not specified by the setup. Do not label recorded sales as real currency or interpret discrepancies as fraud. The course dataset is intentionally small and not suitable for production claims or generalizable statistical inference.

## Safe audit and design considerations

Run [schema-audit.sql](schema-audit.sql) in SSMS after safe initialization. It compares metadata and selected seed observations with the documented values. It only reads data; it does not enforce constraints or clean the original data.

For a hypothetical production redesign, first establish business grain, validate and quarantine unmatched references, define unknown-member handling and resolve archival versioning before adding FKs or uniqueness. A star schema for analytics can be designed separately with fact grain, dimension keys and a documented ETL process. Do not modify original course tables to make them conform to a future model.
