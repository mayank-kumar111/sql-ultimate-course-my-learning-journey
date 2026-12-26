# Beginner SQL challenges

Attempt these independently using the supplied SQL Server learning databases. Use recorded Sales amounts rather than reconstructing revenue from price and quantity. All questions are read-only. Fresh seed data is assumed for answer comparisons.

## B01 — Filter high-scoring customers

MyDatabase: list IDs and scores greater than 500, highest first; use ID as tie-breaker.

## B02 — Normalize names

MyDatabase: return customer IDs and names without leading/trailing spaces.

## B03 — Unique markets

MyDatabase: list unique countries alphabetically.

## B04 — Top two highest scores

MyDatabase: return IDs and scores of the top two customers; break ties by ID.

## B05 — Score categories

MyDatabase: classify each customer as Unknown for NULL, High for score >= 500, otherwise Low.

## B06 — Orders in February 2025

SalesDB: list IDs and recorded sales for current orders in February 2025.

## B07 — Missing customer scores

SalesDB: find customer IDs with missing scores.

## B08 — Order status counts

SalesDB: count current orders per status, sorted by status.

## B09 — Total and average sales

SalesDB: calculate count, total recorded sales and average sales for current orders.

## B10 — Zero quantity

SalesDB: find current orders with zero quantity and show ID, quantity and recorded sales.

[Reveal worked solutions](../solutions/01-beginner.sql) · [Back to exercise guide](../README.md)
