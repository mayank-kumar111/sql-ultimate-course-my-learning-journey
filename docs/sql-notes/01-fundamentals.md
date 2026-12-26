# 01 — Database fundamentals and querying

## Mental model

A relational database organizes facts into tables. A row represents one entity or event at a defined grain; a column represents an attribute. A DBMS manages storage, concurrency, constraints and execution. SQL describes the required result rather than specifying every retrieval step.

A schema groups related objects (for example, Sales.Customers in SalesDB). SQL Server is a DBMS; T-SQL is its SQL dialect. SQL Server Management Studio is a client application, not the database engine.

## How a query works

The engine parses a statement, resolves object names and types, optimizes a plan, and executes it. A useful logical order for understanding a SELECT query is FROM/JOIN, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, TOP. The optimizer can physically execute operations differently while preserving semantics.

| Keyword | Purpose |
| --- | --- |
| SELECT | Choose columns or expressions |
| FROM | Choose the source |
| WHERE | Filter individual rows |
| DISTINCT | Remove duplicate result rows |
| ORDER BY | Specify output ordering |
| TOP | Restrict output rows in SQL Server |

## Worked example

```sql
SELECT TOP (3) id, first_name, score
FROM MyDatabase.dbo.customers
WHERE score IS NOT NULL
ORDER BY score DESC, id;
```

The tie breaker id makes the top-three selection deterministic. Without ORDER BY, row order is not guaranteed. Use IS NULL, not equality to NULL.

Data types matter: INT represents whole numbers; DECIMAL(p,s) is useful for exact numeric values such as money; VARCHAR stores variable-length text using the column collation's encoding (NVARCHAR stores Unicode; UTF-8 collations also support Unicode with VARCHAR on supported SQL Server versions); DATE and DATETIME2 represent dates and date-time values.

## Interview quick checks

- **SQL vs DBMS?** SQL is a language; a DBMS implements data storage, query execution and access control.
- **WHERE vs HAVING?** WHERE filters rows before grouping; HAVING filters groups.
- **Why avoid SELECT * in production?** It can retrieve unnecessary data and make downstream consumers brittle.
- **Is TOP deterministic?** Only with ordering that uniquely determines the selected rows.

Run [Practice 01](../../scripts/personal-practice/01-fundamentals.sql). Compare the initial row counts with [setup expectations](../SETUP.md).
