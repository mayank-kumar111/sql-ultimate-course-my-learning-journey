# Intermediate SQL challenges

Attempt these independently using the supplied SQL Server learning databases. Use recorded Sales amounts rather than reconstructing revenue from price and quantity. All questions are read-only. Fresh seed data is assumed for answer comparisons.

## I01 — Unmatched orders

MyDatabase: list orders whose customer ID does not exist in customers.

## I02 — Customers without orders

SalesDB: list IDs of customers with no current orders.

## I03 — Sales by customer including non-buyers

SalesDB: return each customer ID, current order count and recorded sales total (zero for no orders).

## I04 — Order volume threshold

SalesDB: find customers with at least three current orders.

## I05 — Sales by product category

SalesDB: sum current recorded sales by product category; include products without orders, ordered by category.

## I06 — Direct report counts

SalesDB: return each employee ID and number of direct reports; include employees with none.

## I07 — Archive ID duplicates

SalesDB: identify archive OrderIDs appearing multiple times, with their row counts.

## I08 — Current-only identifiers

SalesDB: determine distinct current OrderIDs not present in the archive (compare IDs only, not event identities).

## I09 — Shipping delay

SalesDB: list current order IDs shipped more than seven calendar days after ordering, with delay days.

## I10 — Conditional aggregation

SalesDB: count delivered and shipped current orders in a single row.

[Reveal worked solutions](../solutions/02-intermediate.sql) · [Back to exercise guide](../README.md)
