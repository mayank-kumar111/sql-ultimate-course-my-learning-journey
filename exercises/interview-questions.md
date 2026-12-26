# SQL interview preparation — 36 questions with answers

Use these original practice questions for campus hiring and data analytics/data science interviews. They are not claimed to be reported questions from a particular employer. Answer aloud before reading the model answer; the suggested follow-ups at the end test reasoning beyond memorization.

## Foundations

**1. What is a relational database?**

Tables store data at a defined row grain; relationships link keys. The DBMS handles constraints, query processing, transactions and access.

**2. SQL vs SQL Server?**

SQL is a query language; SQL Server is a database engine implementing its T-SQL dialect. SSMS is a client.

**3. Primary key vs unique key?**

A primary key identifies rows and cannot contain NULL. A UNIQUE constraint enforces uniqueness; SQL Server's treatment of NULL depends on the key/index definition.

**4. What is a foreign key?**

A constraint referencing a candidate key in another or the same table. It prevents invalid non-NULL references and can specify referential actions.

**5. What is a composite key?**

A key made of multiple columns. Their combination is unique; individual columns need not be unique.

**6. What are DDL, DML, DCL and TCL?**

DDL defines objects, DML inserts/updates/deletes rows, DCL controls permissions, and TCL manages transactions. SELECT is often classified as querying (DQL).

**7. DELETE vs TRUNCATE vs DROP?**

DELETE can filter rows; TRUNCATE removes all table rows with restrictions and typically resets identity; DROP removes the object. SQL Server can roll back these operations in a valid explicit transaction, subject to restrictions.

**8. WHERE vs HAVING?**

WHERE filters input rows; HAVING filters groups after aggregation.

**9. COUNT(*) vs COUNT(column)?**

COUNT(*) counts rows, including rows with NULLs; COUNT(column) excludes NULL values. COUNT(DISTINCT column) counts distinct non-NULL values.

**10. What is NULL?**

An unknown or missing value, not zero or an empty string. Compare using IS NULL; ordinary equality involving NULL may evaluate to UNKNOWN.

**11. Why does SELECT TOP require ORDER BY?**

Without explicit ordering, selected rows are not guaranteed. Add a unique tie-breaker for deterministic results.

**12. What are ACID properties?**

Atomicity, consistency, isolation and durability. Transactions should be all-or-nothing, preserve defined constraints, manage concurrent effects and retain committed changes under normal durability settings.

## Intermediate SQL

**13. INNER vs LEFT JOIN?**

INNER returns matches only; LEFT also retains unmatched left rows with NULL right-side fields. A WHERE predicate on the right table can unintentionally remove unmatched rows.

**14. What causes a join to multiply rows?**

Multiple matches per join key, such as one-to-many relationships. Establish the expected grain and aggregate or resolve relationships intentionally.

**15. UNION vs UNION ALL?**

UNION removes duplicate projected rows; UNION ALL concatenates all rows. Use ALL when retaining duplicates is correct.

**16. EXISTS vs IN vs NOT IN?**

EXISTS checks row existence; IN checks membership. NOT IN may become UNKNOWN when its list contains NULL, so NOT EXISTS is often safer for anti-joins.

**17. What is a self join?**

Joining a table to itself using aliases, such as employees and their managers.

**18. What is normalization?**

Design based on dependencies to reduce redundancy and update anomalies. 1NF uses atomic values, 2NF removes partial key dependencies, and 3NF removes transitive non-key dependencies.

**19. GROUP BY vs DISTINCT?**

GROUP BY groups records and supports aggregates; DISTINCT removes duplicate projected rows. For a simple list of unique values, DISTINCT is clearer.

**20. COALESCE vs ISNULL in T-SQL?**

COALESCE accepts several inputs and follows CASE-like type precedence; ISNULL takes two arguments and typically returns the type of the first argument. Type/length and nullability differences can matter.

**21. How do you avoid division by zero?**

Use NULLIF(denominator, 0), cast appropriately to preserve decimal precision, and decide how NULL results should be reported.

**22. What is a correlated subquery?**

A subquery that references an outer query column. Its logical result depends on the outer row; the optimizer may transform it into another execution strategy.

**23. What is a CTE?**

A named query expression scoped to the following statement, useful for readability, recursion and staged calculations. It is not guaranteed to be materialized.

**24. CTE vs temporary table?**

A CTE exists as a query expression for one statement; a temporary table stores intermediate rows in tempdb and can be reused, indexed and have statistics.

## Advanced, analytics and ML

**25. GROUP BY vs window functions?**

Grouping collapses rows; window functions compute over a defined partition while preserving its input rows.

**26. ROW_NUMBER, RANK and DENSE_RANK?**

ROW_NUMBER assigns unique numbers; RANK shares ranks on ties and leaves gaps; DENSE_RANK shares ranks without gaps. Use unique tie-breakers only where unique row selection is intended.

**27. LAG vs LEAD?**

LAG accesses a preceding row in a defined order; LEAD accesses a following row. Neither guarantees a preceding calendar period unless the input grain is complete.

**28. View vs stored procedure?**

A regular view represents a reusable query, while a stored procedure is an executable batch that may accept parameters and perform multiple operations.

**29. What is an index?**

A structure supporting data access and sometimes ordering. It may reduce reads for selective queries but introduces storage and modification overhead.

**30. Clustered vs nonclustered index?**

A clustered rowstore index organizes the data rows in its B-tree leaf level; a nonclustered index stores independent keys and row locators. A table can have only one clustered index.

**31. How to optimize a slow query?**

Measure the actual plan and IO/time, inspect row estimates, avoid unnecessary columns and non-sargable predicates, then test appropriate indexing or query rewrites. Avoid claiming speedups without comparable measurements.

**32. What is a transaction deadlock?**

Two or more transactions hold resources that each other needs. SQL Server chooses a victim to break the cycle. Use consistent access ordering, short transactions and safe retry logic.

**33. How to prevent SQL injection?**

Use bound parameters for values, allowlist dynamic identifiers when needed, and apply least privilege. Do not concatenate arbitrary user input.

**34. How would you validate a sales dashboard?**

Define grain and metric, check nulls and duplicate keys, reconcile counts/totals against source rows, test date boundaries, and document currency, exclusions and limitations.

**35. What is point-in-time data leakage?**

Using features or record versions not available at the prediction cutoff. Filter by event and availability timestamps, use as-of history, and enforce time-based evaluation.

**36. How do you handle duplicates in an archive?**

First determine whether repeated IDs are duplicate events or legitimate snapshots. Use documented keys and timestamp rules; preserve ambiguous ties or surface them for review instead of blindly deleting.

## Interview follow-ups (practice aloud)

- A LEFT JOIN produces 12 rows for 10 customers. When is that valid, and how would you check the grain?
- How would you return all ties for the second-highest salary? What if two employees have the highest salary?
- A month is missing from a revenue time series. How should a calendar spine change your LAG-based calculation?
- If current orders and archived snapshots share OrderID, how would you identify genuinely unique business events?
- If an order is created before a model's prediction cutoff but its status changes afterward, how would you reconstruct only information available beforehand?
- An index reduces logical reads but increases insert cost. What evidence would justify retaining it?

## Mock interview format

Attempt three concept questions and one coding challenge per session. Suggested scoring out of 10: correctness (4), reasoning and grain (2), edge cases and NULL handling (2), validation (1), clarity (1). A score is a study signal rather than a hiring prediction.
