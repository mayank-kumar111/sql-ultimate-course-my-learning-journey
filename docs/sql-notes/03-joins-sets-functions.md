# 03 — Joins, set operators and row-level functions

## Joins

A join matches rows using a predicate. INNER returns matches; LEFT preserves all left rows; RIGHT preserves all right rows; FULL preserves unmatched rows on both sides; CROSS returns the Cartesian product. Multiple matches multiply output rows, so identify the grain before summing.

```sql
SELECT c.CustomerID, c.FirstName, o.OrderID
FROM SalesDB.Sales.Customers AS c
LEFT JOIN SalesDB.Sales.Orders AS o
    ON o.CustomerID = c.CustomerID
ORDER BY c.CustomerID, o.OrderID;
```

Moving a right-table filter from ON to WHERE can eliminate the NULL-extended rows of a LEFT JOIN. Use NOT EXISTS for anti-joins; NOT IN can behave unexpectedly if the subquery contains NULL.

## Sets

UNION removes duplicate result rows; UNION ALL preserves them. INTERSECT returns shared distinct rows; EXCEPT returns distinct rows from the left input absent from the right. Inputs need compatible column counts and data types. Set operations stack compatible results vertically; joins combine attributes horizontally.

## Row-level functions

| Area | Example and intent |
| --- | --- |
| String | TRIM is available from SQL Server 2017; LTRIM/RTRIM work on older versions |
| Numeric | ROUND(value, 2) rounds to two decimal places |
| Date/time | DATEFROMPARTS creates a date; DATEDIFF counts date-part boundaries |
| Type conversion | TRY_CONVERT returns NULL for many invalid conversions (some conversions still error) |
| Missing values | COALESCE returns the first non-NULL expression |
| Branching | CASE returns a value based on conditions |

SQL uses three-valued logic: comparisons with NULL often return UNKNOWN; WHERE retains TRUE. Distinguish missing values from valid zero or empty string.

## Interview quick checks

- **UNION vs UNION ALL?** Deduplication versus preserving duplicates, with potentially different performance costs.
- **What causes duplicate rows after a join?** One-to-many or many-to-many matches, or an incomplete join condition.
- **Can NULL equal NULL?** Use IS NULL to test for missingness, not ordinary equality.

Run [Practice 03](../../scripts/personal-practice/03-joins-sets-functions.sql) and inspect unmatched customers and archive order identifiers.
