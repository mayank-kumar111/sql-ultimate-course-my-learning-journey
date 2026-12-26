# 02 — DDL, DML, keys and transactions

## Data definition and manipulation

DDL defines database structure: CREATE, ALTER, DROP and, in SQL Server, TRUNCATE TABLE. DML changes rows: INSERT, UPDATE and DELETE. SELECT retrieves rows. Permissions are managed using statements such as GRANT and REVOKE (DCL); transactions use BEGIN TRANSACTION, COMMIT and ROLLBACK.

| Constraint | Purpose |
| --- | --- |
| PRIMARY KEY | Unique, non-null row identity |
| FOREIGN KEY | Referential integrity against a referenced unique key |
| UNIQUE | Enforce uniqueness |
| NOT NULL | Require an attribute value |
| CHECK | Restrict valid values |
| DEFAULT | Supply a value when a column is omitted |

A logical relationship is not necessarily an enforced foreign key. The provided course setup has intentionally unenforced relationships to demonstrate unmatched joins.

## Worked example

```sql
CREATE TABLE #StudyScores (
    StudentID int PRIMARY KEY,
    Score int NOT NULL CHECK (Score BETWEEN 0 AND 100)
);
INSERT INTO #StudyScores VALUES (1, 80);
BEGIN TRANSACTION;
UPDATE #StudyScores SET Score = 95 WHERE StudentID = 1;
ROLLBACK TRANSACTION;
SELECT StudentID, Score FROM #StudyScores;
DROP TABLE #StudyScores;
```

The final score is 80 because the UPDATE was rolled back. A transaction groups operations into one unit. ACID: atomicity (all or nothing), consistency (valid state), isolation (control concurrent effects) and durability (committed changes survive failures under normal durability settings). SQL Server uses mechanisms including locking, row versioning and transaction logging.

Normalization reduces redundancy: 1NF requires atomic attribute values, 2NF removes partial dependencies on a composite candidate key, and 3NF removes transitive dependencies of non-key attributes on a key. A normalized design is useful for transactions; dimensional models may intentionally denormalize for analytics.

## Interview quick checks

- **DELETE vs TRUNCATE vs DROP?** DELETE removes selected rows; TRUNCATE removes all rows with restrictions and resets identity in typical SQL Server usage; DROP removes the object. In SQL Server all three can be rolled back when performed within a suitable explicit transaction, subject to statement restrictions.
- **Primary key vs foreign key?** One identifies a row; the other constrains references.
- **Why filter an UPDATE?** Without WHERE, every target row can be changed.

Run [Practice 02](../../scripts/personal-practice/02-data-definition-and-transactions.sql) in a dedicated SSMS query session with no open transaction. All modifications target a session-local table.
