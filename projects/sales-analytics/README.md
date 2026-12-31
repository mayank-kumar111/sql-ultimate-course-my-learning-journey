# What drove the observed sales pattern?

This project gives a sales manager three views of the same extract. It compares monthly recorded sales, counts buyers by purchase frequency, and identifies the highest-selling product in each category.

Run [report.sql](report.sql) in SSMS against the instance hosting SalesDB. Each query aggregates at its reporting grain before applying comparisons. LAG compares successive observed months. DENSE_RANK retains joint leaders. Starting the frequency query from the customer table includes registered customers with zero orders.

| Month in 2025 | Orders | Recorded sales | Change from previous observation |
| --- | ---: | ---: | ---: |
| January | 4 | 105 | — |
| February | 4 | 195 | +90 |
| March | 2 | 80 | −115 |

February had the same order count as January and 90 more recorded sales. One February order alone records 90 and appears in the [price discrepancy review](../sales-eda/README.md). The last observed order was March 15. Month completeness is unknown, which limits interpretation of the March decline.

Three customers made repeat purchases, one ordered once, and one had zero orders. Bottle led Accessories with 140 recorded sales. Caps led Clothing with 75. Frequency is measured only across this extract.

**Validation.** The monthly counts must sum to 10 and monthly sales to 380. The three customer segments must sum to five registered customers. Compare category leaders with the full category totals from the [warehouse report](../sales-warehouse/03-validate.sql). The small sample supports query validation and interview discussion. See the [project guide](../README.md) for source attribution and prerequisites.
