# Database architecture — SQL Server

This architecture guide describes the actual schema created by the original course's SQL Server initialization files, not a redesigned production warehouse. The course datasets are credited to Data With Baraa; these diagrams and dictionary are separate explanatory additions.

## Quick reference

| Database | Tables | Columns | Primary keys | Enforced foreign keys |
| --- | ---: | ---: | ---: | ---: |
| MyDatabase | 2 | 8 | 2 | 0 |
| SalesDB | 5 | 41 | 4 | 0 |
| Total | 7 | 49 | 6 | 0 |

Counts and definitions refer to a fresh initialization. MyDatabase's unqualified table names are documented under the usual dbo schema, consistent with the course exercises. SalesDB explicitly creates the Sales schema.

## Architecture and data flow

```mermaid
flowchart LR
    A[Course SQL initialization scripts] --> B[MyDatabase]
    A --> C[SalesDB]
    B --> D[Beginner queries in SSMS]
    C --> E[Joins, windows and analytics in SSMS]
    E --> F[Planned personal portfolio projects]
```

The SQL Server scripts create and seed the two independent databases. The provided CSVs and backups are alternative learning resources; the displayed workflow uses the initialization SQL rather than implying that the CSVs are automatically imported. Only run initialization on disposable learning databases: it drops and recreates the named databases.

## MyDatabase — beginner practice model

![MyDatabase: customers and orders logical relationship](diagrams/mydatabase.svg)

[Editable Graphviz source](diagrams/mydatabase.dot) · [Original setup SQL](../../datasets/sql-server/init-sqlserver-mydatabase.sql)

## SalesDB — sales practice model

![SalesDB: customers, products, employees, current orders and order archive](diagrams/salesdb.svg)

[Editable Graphviz source](diagrams/salesdb.dot) · [Original setup SQL](../../datasets/sql-server/init-sqlserver-salesdb.sql)

The diagrams intentionally summarize key attributes; the [complete data dictionary](DATA_DICTIONARY.md) lists every column and SQL type. PK = primary key; REF = logical reference, **not an enforced FK**. Each logical child row can match zero or one parent via its parent key; a parent may match zero or many child rows. Archive and current order IDs are not globally unique event identifiers; there is no enforced link between those tables.

## Schema references and validation

- [Complete data dictionary (49 columns)](DATA_DICTIONARY.md)
- [Relationship and data-quality guide](RELATIONSHIPS_AND_QUALITY.md)
- [Read-only schema and quality audit](schema-audit.sql)
- [Original SalesDB data model](../00_SalesDB_DataModel.png)
- [Local setup guide](../SETUP.md)

Graphviz sources can be rendered with `dot -Tsvg diagrams/mydatabase.dot -o diagrams/mydatabase.svg` (and the equivalent SalesDB command), from this folder. SVGs are included so the diagrams can be read without installing Graphviz. The table/column/key inventory was checked against the source DDL, and all 17 seed checks matched in an adapted SQLite harness using the original inserts. SQL Server catalog queries and native T-SQL execution have not been run; verify them locally.
