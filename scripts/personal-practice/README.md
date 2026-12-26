# Personal worked examples (T-SQL)

These six new scripts accompany the [study notes](../../docs/sql-notes/README.md). They are distinct from the original course examples.

Prerequisites: SQL Server 2016+; [initialize both disposable practice databases](../../docs/SETUP.md) only if safe. Use SSMS, a new query window and no open transactions. Run one file at a time. Course data is read via fully qualified names. Scripts 02, 05 and 06 use temporary tables scoped to the session; they do not modify permanent course objects. Script 06 may briefly enable STATISTICS IO/TIME within the session.

| Script | Topics |
| --- | --- |
| [01](01-fundamentals.sql) | Projection, filtering, sorting, DISTINCT and TOP |
| [02](02-data-definition-and-transactions.sql) | DDL, constraints, DML and rollback |
| [03](03-joins-sets-functions.sql) | Joins, sets, functions, NULL and CASE |
| [04](04-aggregation-and-windows.sql) | Grouping, ranking, running totals and LAG |
| [05](05-advanced-sql.sql) | Subqueries, CTEs, temp tables and parameters |
| [06](06-performance-and-analytics.sql) | Date ranges, temporary index demonstration and metrics |

Expected outputs in comments come from the seed definitions or self-contained sample rows, not from an executed SQL Server test. After running each file, note the outcome in the learning tracker. Do not check off topics solely because these files exist.
