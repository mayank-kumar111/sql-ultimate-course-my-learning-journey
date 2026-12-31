# SQL portfolio projects

Three reproducible projects use the same SalesDB order extract so each result can be traced from source profiling through reporting and warehouse validation.

| Run order | Project | Question |
| --- | --- | --- |
| 1 | [Sales exploratory data analysis](sales-eda/README.md) | Does recorded sales reconcile with quantity and list price? |
| 2 | [Advanced sales analytics](sales-analytics/README.md) | How do sales, purchase frequency and product leaders vary across the extract? |
| 3 | [Sales data warehouse and ETL](sales-warehouse/README.md) | Can a repeatable load preserve each order and its recorded amount? |

## Setup and evidence

Use [the local setup guide](../docs/SETUP.md) if you need the course database. Its initialization script recreates SalesDB. An existing initialized disposable instance works directly. The first two projects read source data. The warehouse runbook uses its own MayankSalesLab target.

The original [course seed](../datasets/sql-server/init-sqlserver-salesdb.sql) and [course materials](https://github.com/DataWithBaraa/sql-ultimate-course) are by Baraa Khatib Salkini. These projects add analytical queries, a dimensional model, and validation steps. All amounts are in unspecified units.

Seven analytical result sets and two warehouse result sets were checked against the original seed inserts using SQLite adaptations for database names, date functions and transaction syntax. The adapted load produced identical rows on replay and preserved the prior warehouse snapshot when an unmatched product was injected. Native SQL Server execution, lock behavior and T-SQL error handling still require verification in SSMS.
