# 04 — Aggregation and window functions

## Aggregation

GROUP BY changes the grain to one row per group. COUNT(*) counts rows, COUNT(column) counts non-NULL values, SUM/AVG ignore NULL inputs, and AVG on integer input in SQL Server returns an integer type. Cast before averaging when fractional precision matters.

```sql
SELECT CustomerID, COUNT(*) AS order_count,
       SUM(CAST(Sales AS bigint)) AS total_sales
FROM SalesDB.Sales.Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 2
ORDER BY total_sales DESC, CustomerID;
```

## Window functions

Window functions calculate values across related rows without collapsing them. OVER(PARTITION BY ... ORDER BY ...) defines the calculation scope. A frame such as ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW gives a running calculation. An explicit ROWS frame and a unique ordering avoid ambiguity from ties.

| Function | Common use |
| --- | --- |
| ROW_NUMBER | Number rows uniquely within a partition |
| RANK | Rank with gaps after tied rows |
| DENSE_RANK | Rank without gaps |
| SUM OVER | Running total or partition total |
| LAG / LEAD | Compare with a preceding or following row |
| AVG OVER | Moving average |

For a top-N-per-group query, calculate ROW_NUMBER in a CTE, then filter in the outer query. A window expression cannot be used directly in WHERE.

## Interview quick checks

- **GROUP BY vs window functions?** GROUP BY collapses rows. Windows usually retain the query's input grain.
- **RANK vs DENSE_RANK?** Ties share a rank in both; only RANK leaves gaps.
- **Why use a date plus ID for a running sum?** It defines deterministic order for multiple events on the same date.
- **Why protect division?** NULLIF(denominator, 0) avoids division-by-zero; specify how unavailable results are represented.

Run [Practice 04](../../scripts/personal-practice/04-aggregation-and-windows.sql) to compare per-customer and order-level results.
