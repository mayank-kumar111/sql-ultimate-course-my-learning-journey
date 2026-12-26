# Personal SQL practice and interview preparation

30 coding challenges and 36 interview questions with model answers. These learning resources are original additions separate from the supplied Data With Baraa course examples.

## Coding challenges

| Difficulty | Questions | Worked T-SQL solutions |
| --- | --- | --- |
| Beginner | [10 challenges](questions/01-beginner.md) | [Answers](solutions/01-beginner.sql) |
| Intermediate | [10 challenges](questions/02-intermediate.md) | [Answers](solutions/02-intermediate.sql) |
| Advanced | [10 challenges](questions/03-advanced.md) | [Answers](solutions/03-advanced.sql) |

## Interview preparation

[36 interview questions and model answers](interview-questions.md), including data science/analytics scenarios, realistic follow-up prompts and a mock-interview scoring rubric.

## How to practise

1. Set up the original disposable databases using the [setup guide](../docs/SETUP.md). Do not run initialization against a database containing needed data.
2. Try one challenge without opening the answer. Explain your data grain, joins and edge cases.
3. Run your query in SSMS and compare result columns and values with the worked solution. The comments specify expected rows in result-column order, based on the supplied fresh seed inserts. Dates and numeric display precision may differ from SSMS formatting.
4. Note mistakes and outcomes in the [learning checklist](../docs/LEARNING_PROGRESS.md). Do not mark completion based solely on the presence of a solution.

All solutions are read-only and use fully qualified course table names. Expected results were checked against the course seed data using a locally adapted SQLite compatibility harness (T-SQL date functions, TOP and COUNT_BIG translated). That is not a SQL Server execution or syntax certification. Verify T-SQL in SSMS; the supplied database may produce different results after modifications. Review the [study modules](../docs/sql-notes/README.md) when a topic needs revision.
