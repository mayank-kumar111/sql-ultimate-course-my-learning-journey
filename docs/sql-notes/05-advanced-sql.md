# 05 — Advanced querying and database objects

## Query composition

A subquery can return scalar values, a set of rows, or correlated results based on an outer row. EXISTS tests whether a matching row exists. A CTE gives a query expression a name for the following statement; it is not inherently materialized in SQL Server. A temporary table stores intermediate rows in tempdb for reuse and may have indexes and statistics.

```sql
;WITH CustomerSales AS (
    SELECT CustomerID, SUM(CAST(Sales AS bigint)) AS total_sales
    FROM SalesDB.Sales.Orders
    GROUP BY CustomerID
)
SELECT CustomerID, total_sales
FROM CustomerSales
WHERE total_sales > 50
ORDER BY total_sales DESC, CustomerID;
```

| Object | Purpose |
| --- | --- |
| View | Named query exposing a reusable interface; a normal view does not persist results |
| Temporary table | Session-local working data (names starting with #) |
| Stored procedure | Named callable batch, often parameterized |
| Trigger | Runs automatically for specified database events |
| Function | Reusable expression or table-returning object with SQL Server restrictions |

SQL Server triggers for DML can receive multiple rows in inserted/deleted. Do not assume one row per trigger execution. Stored procedures can accept parameters, use transactions and return result sets. Prefer parameterized data values over concatenated SQL strings.

Views, permanent procedures and triggers affect database objects; their full course demonstrations are [scripts 20–23](../../scripts/README.md). The personal executable practice instead uses CTEs, subqueries, a temporary table and parameterized dynamic SQL with no persistent changes.

## Interview quick checks

- **CTE vs temporary table?** CTE scope is one statement; a temp table holds rows across statements in its session. Performance depends on the plan and workload.
- **View vs stored procedure?** A view is queried like a table; a procedure is executed and can perform multiple operations.
- **Can a trigger process multiple rows?** Yes, SQL Server DML triggers are statement-level.

Run [Practice 05](../../scripts/personal-practice/05-advanced-sql.sql).
