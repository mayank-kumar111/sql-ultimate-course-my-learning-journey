# Build and reconcile a sales reporting warehouse

The reporting requirement is one fact row per current order, joined to a customer country and product category. A full refresh copies the course extract into a dedicated SQL Server learning database. The two dimensions retain current attributes and source identifiers. This design supports a single source with stable keys.

```text
SalesDB.Sales.Customers → #StageCustomer → DimCustomer ─┐
SalesDB.Sales.Products  → #StageProduct  → DimProduct  ─┼→ category report
SalesDB.Sales.Orders    → #StageOrder    → FactOrder   ─┘
```

FactOrder has an OrderID primary key and foreign keys to both dimensions. Stage rows are checked for unmatched references before the target refresh. The transaction checks row count and compares every staged fact column with its target counterpart before commit. A failed load rolls back. The load preserves zero quantities and recorded sales discrepancies for downstream review.

## Reproduce in SSMS

1. Connect to a local learning instance containing the supplied SalesDB. Create an empty database named **MayankSalesLab** for this project, for example with `CREATE DATABASE MayankSalesLab;` in a new query window.
2. Select **MayankSalesLab** in the SSMS database dropdown. Run [01-schema.sql](01-schema.sql) once to create the three tables. Use an account with read access to the course tables and create/write access in the lab.
3. Run [02-load.sql](02-load.sql). Each execution replaces the contents of the three project tables in one transaction. The script checks the active database before writing.
4. Run [03-validate.sql](03-validate.sql). On a fresh seed, expect 5 customers, 5 products, 10 fact rows and 380 recorded sales.
5. Run the load and validation again with the same source. Compare both output grids with the first run. Counts, category amounts and order totals should match.

| Category | Fact orders | Recorded sales |
| --- | ---: | ---: |
| Accessories | 7 | 245 |
| Clothing | 3 | 135 |

The fact total reconciles with the [source profile](../sales-eda/profile.sql). The category report demonstrates that joining products preserves all ten orders. A customer or product reference missing from staging stops the load so the source issue can be investigated.

**Scope.** This is a current-state full refresh. Historical dimension tracking, archive ingestion and incremental change capture would require additional source history and business rules. See [verification scope](../README.md) before interpreting the results.
