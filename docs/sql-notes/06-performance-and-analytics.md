# 06 — Performance, analytics and AI-assisted SQL

## Optimization

SQL Server's optimizer evaluates plans based on estimated cost, available indexes and statistics. The actual execution plan can expose row estimates versus actual rows, join methods, scans/seeks and costly operators. A scan is not inherently bad; a seek is not always faster.

Indexes can speed selective reads but consume space and add write maintenance. A clustered index determines the rowstore table's clustered B-tree organization; a nonclustered index is a separate structure with keys and row locators. Composite index key order matters. Include columns can cover a query. Partitioning splits logical data by a partition function/scheme and can aid management and elimination, but does not automatically accelerate queries.

Prefer search-friendly predicates for date filtering:

```sql
SELECT OrderID, OrderDate, Sales
FROM SalesDB.Sales.Orders
WHERE OrderDate >= '20250101' AND OrderDate < '20250201';
```

A half-open range works for dates and date-times. Applying a function such as YEAR to an indexed date column can prevent efficient seeks. Measure with actual plans and STATISTICS IO/TIME on comparable workloads; a tiny sample cannot prove a production speedup.

## Analytics workflow

1. Define the business question and grain (e.g. one row per current order).
2. Profile row counts, NULLs, duplicates and key relationships.
3. Calculate metrics from the correct grain; document exclusions and time period.
4. Reconcile aggregates against independent totals before interpreting results.

Use recorded Sales values as supplied in the course data rather than assuming quantity multiplied by list price equals recorded sales. Keep archived snapshots separate from current orders unless a validated rule identifies unique events.

## AI-assisted SQL

Use generated SQL as a draft. Give the model schema and sanitized requirements, review joins and data types, inspect for destructive statements, run read-only checks locally, validate totals and edge cases, and never submit secrets or private customer records. Treat model-generated output and performance claims as unverified.

## Interview quick checks

- **When can indexes hurt?** Heavy writes, redundant indexes or low-selectivity access patterns.
- **Why compare estimated and actual rows?** Large estimation errors can contribute to poor plan choices.
- **Partitioning vs indexing?** Partitioning divides data for management and possible elimination; indexes support access patterns.
- **What is data leakage in analytics/ML?** Using information unavailable at prediction time; SQL features must respect the prediction cutoff.

Run [Practice 06](../../scripts/personal-practice/06-performance-and-analytics.sql). Inspect the actual plan in SSMS and record observations without claiming a measured speedup unless you have evidence.
