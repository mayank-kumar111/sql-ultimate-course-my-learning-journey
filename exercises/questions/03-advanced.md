# Advanced SQL challenges

Attempt these independently using the supplied SQL Server learning databases. Use recorded Sales amounts rather than reconstructing revenue from price and quantity. All questions are read-only. Fresh seed data is assumed for answer comparisons.

## A01 — Second-highest distinct salary

SalesDB: return every employee earning the second-highest distinct non-NULL salary.

## A02 — Latest order per customer

SalesDB: return customer ID and latest current order ID for each customer who ordered; break date ties by descending OrderID, exclude missing dates.

## A03 — Monthly sales with running total

SalesDB: compute monthly current recorded sales and cumulative sales in chronological order for observed months.

## A04 — Month-over-month change

SalesDB: show observed monthly sales and absolute change against the preceding observed month; first change NULL. Do not imply a missing calendar month has sales.

## A05 — Order share of total sales

SalesDB: return each current order ID and its recorded sales as a percentage of total, rounded to 2 decimal places.

## A06 — Above-average customer spend

SalesDB: identify customers whose current total spend exceeds the average total across purchasing customers only.

## A07 — Most recent archive snapshot

SalesDB: for each non-NULL OrderID repeated among rows with a non-NULL CreationTime, return rows having the latest CreationTime; keep all ties rather than inventing a unique snapshot key.

## A08 — Product ranking by category

SalesDB: rank products within each category by current recorded sales, including products with zero orders. Return rank 1 and all ties.

## A09 — Point-in-time features for ML

SalesDB: produce one row per customer with count and sum of current orders strictly before February 1, 2025, using CreationTime as the recorded availability cutoff as well. Include no-history customers.

## A10 — Reconcile order totals

SalesDB: compare count and recorded sales total directly from current orders with a sum of customer-ID groups (including NULL IDs); return both results and a pass/fail flag.

[Reveal worked solutions](../solutions/03-advanced.sql) · [Back to exercise guide](../README.md)
