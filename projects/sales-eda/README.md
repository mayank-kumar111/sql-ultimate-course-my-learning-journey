# Can we trust the sales total?

A reporting analyst needs a baseline before publishing category or monthly sales. This project traces the total to individual orders and checks whether multiplying quantity by today's listed price reproduces the recorded amount.

## Run and interpret

Open [profile.sql](profile.sql) in SSMS connected to the instance hosting the course SalesDB. Run the four SELECT statements together. The first result sets the baseline, the next two explain price differences and product coverage, and the final query inspects the archive before any historical comparison.

| Fresh seed observation | Result |
| --- | --- |
| Current orders / purchasing customers | 10 / 4 |
| Order dates | 1 January through 15 March 2025 |
| Recorded sales / missing amounts | 380 / 0 |
| Orders without a product match | 0 |
| Archive IDs with multiple versions | ID 4 has 2 rows, ID 6 has 3 |

Order 8 records 90 with quantity 3 and list price 10. Order 10 records 60 with zero quantity and list price 15. These two orders explain the entire difference of 120 between recorded and price-derived totals. Report recorded sales and retain the order IDs for follow-up. Price history and discount details would be needed to explain the difference.

**Validation.** Verify that the two differences sum to 120 and that the missing-product query returns zero. Reconcile the 380 baseline with the [monthly report](../sales-analytics/report.sql). Currency and the cause of the discrepancies are unspecified. Archive versions require an identity rule before combining them with current orders.

Source and run prerequisites are in the [project guide](../README.md).
