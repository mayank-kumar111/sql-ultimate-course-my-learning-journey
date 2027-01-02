# Final repository review and SQL Server verification

The seven repository development phases cover setup, presentation, study notes, interview practice, database architecture, three portfolio projects, and final documentation. The repository is a learning resource. Mark personal learning milestones only after performing the exercises.

## Repository inventory

| Resource | Coverage |
| --- | --- |
| Original course lessons | 27 numbered SQL files |
| Dataset initialization | 6 files across SQL Server, PostgreSQL and MySQL |
| Personal study notes and worked examples | 6 modules and 6 T-SQL practice scripts |
| Coding challenges | 30 questions and 3 solution files |
| Interview preparation | 36 questions with model answers |
| Database architecture | 2 database diagrams, 7 tables, 49 documented columns and 1 audit script |
| Portfolio projects | 3 case studies and 5 SQL scripts |

The total is 48 SQL files. See the [original course attribution](../README.md#course-resources-and-attribution), [learning tracker](LEARNING_PROGRESS.md), and [project guide](../projects/README.md).

## Verification evidence and limits

| Check | Status |
| --- | --- |
| Repository-local Markdown links | Phase 7 snapshot: 185/185 links across 27 Markdown files resolved. Missing-file and missing-anchor fixtures were detected. |
| Practice challenge expected results | 30/30 matched in a previous adapted SQLite run |
| Database seed audit | 17/17 matched in a previous adapted SQLite run |
| Portfolio analytical and warehouse results | 9/9 matched in a previous adapted SQLite run |
| Warehouse load replay and invalid reference rollback | Passed in the adapted SQLite run |
| Native SQL Server execution and catalog results | Pending local SSMS verification |

Prior SQLite harness runs used the original seed rows and translated SQL Server-specific syntax where necessary. They establish expected sample results, not native SQL Server syntax, catalog, transaction or lock behavior. The original course scripts contain demonstrations that may deliberately change data or raise errors.

## 1. Documentation check

From the repository root, with Python 3.9 or newer:

```powershell
python scripts/tools/check_documentation.py
```

A zero exit status means the checked relative inline Markdown links and Markdown heading anchors resolve. External websites and links embedded in fenced examples, reference definitions or raw HTML are outside this small checker's scope.

## 2. Native SQL Server acceptance checklist

Use your own local disposable SQL Server Express instance and SSMS. Follow the [setup guide](SETUP.md) to initialize MyDatabase and SalesDB if needed. Initialization drops and recreates the named databases, so do not run it on data you need.

| Order | File or resource | Expected evidence |
| --- | --- | --- |
| 1 | [Setup checks](SETUP.md#4-verify-the-fresh-setup) | MyDatabase has 5 customers and 4 orders. SalesDB has 5 customers, 5 products, 10 current orders and 10 archive records. |
| 2 | [Schema audit](database-architecture/schema-audit.sql) | 7 tables, 49 columns, 6 primary keys, no declared foreign keys, 17 seed observations marked PASS. |
| 3 | [Six personal practice scripts](../scripts/personal-practice/README.md) | Execute separately and compare with comments. Temporary tables and transactions remain scoped to the practice session. |
| 4 | [Challenge solutions](../exercises/README.md#coding-challenges) | Compare all 30 queries against the expected result rows on the unmodified seed. |
| 5 | [EDA](../projects/sales-eda/profile.sql) | 10 orders, 4 purchasing customers, 380 recorded sales and discrepancy orders 8 and 10. |
| 6 | [Analytics](../projects/sales-analytics/report.sql) | Monthly recorded totals 105, 195 and 80. Segment counts 1, 1 and 3. |
| 7 | [Warehouse instructions](../projects/sales-warehouse/README.md) | Create an empty MayankSalesLab, run schema once, then load and validate. Expect 5 customers, 5 products, 10 orders and 380 recorded sales. |
| 8 | [Warehouse repeat load](../projects/sales-warehouse/02-load.sql) | Run load and validation again in MayankSalesLab. Category totals remain 245 and 135. |

Keep the original seed data unchanged during these checks. Run original DDL/DML exercises separately and reset a disposable database only when it is safe. If you encounter an unexpected result, capture the file name, SQL Server version, error message and actual versus expected result before changing a query. Avoid sharing credentials or private connection details.

## 3. Record your own results

| Date | Check | SQL Server version | Actual result | Pass / fail |
| --- | --- | --- | --- | --- |
| — | — | — | — | Pending |

Record only checks actually performed. Update the [learning progress](LEARNING_PROGRESS.md) based on independent practice, and use the [interview preparation](../exercises/interview-questions.md) to explain the projects in your own words.

The repository's original content and MIT license are credited to Data With Baraa. All personal case studies use the small supplied sample dataset. Currency and business reasons for recorded price discrepancies are unspecified.
