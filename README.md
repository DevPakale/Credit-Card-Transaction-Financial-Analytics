# Credit Card Financial Analytics

An end-to-end financial analytics project using Python, MySQL and Power BI to explore credit card transaction activity and fraud labels. The workflow covers data understanding, cleaning, database ingestion, SQL analysis and interactive dashboard reporting.

## Project highlights

| Metric | Result |
| --- | ---: |
| Transactions | 1,296,675 |
| Fraud-labelled transactions | 7,506 |
| Transaction flag rate | 0.58% |
| Total transaction amount | $91,222,428.90 |
| Amount on fraud-labelled transactions | $3,988,088.61 |
| Share of amount on flagged transactions | 4.37% |

The observations span January 2019 to June 2020. June 2020 is a partial month. Dollar formatting follows the dashboard. The flagged amount does not measure confirmed financial loss.

[Download the detailed 18-page report](report/Credit_Card_Financial_Analytics_Report.pdf)

## Power BI dashboards

### Amount transaction overview

![Power BI transaction overview showing amount by state, gender and month](Assets/Dashboard/Screenshot%202026-12-30%20204449.png)

### Fraud rate overview

![Power BI fraud overview showing category rates, gender comparison and monthly activity](Assets/Dashboard/Screenshot%202026-12-30%20204503.png)

The report pages support exploration by transaction category. The screenshots show rounded values. Review the metric definitions below when interpreting the cards and charts.

## Business questions

- How many transactions are flagged, and what share of transaction value do they represent?
- Which categories have the highest flag rates and the largest flagged counts?
- How do transaction volumes and flag rates change over time?
- Which states account for the most transaction value?
- How does transaction size vary between flagged and unflagged records?
- Where could an investigation team focus its review capacity?

## Tools and workflow

| Tool | Role |
| --- | --- |
| Python, Pandas, NumPy | Inspect, transform and export transaction data |
| Jupyter Notebook | Document data understanding and cleaning |
| MySQL | Load the cleaned table and run aggregate queries |
| Power BI Desktop | Build interactive transaction and fraud views |
| SQL | Calculate grouped totals, counts and flag rates |

1. **Collect and inspect:** Read the supplied raw CSV and profile dimensions, types, missing values, duplicates and label distributions.
2. **Prepare:** Drop the exported index, standardise column names, combine name fields, parse dates and recode the fraud flag to Yes or No.
3. **Validate:** Check transaction ID uniqueness, row counts, missing values and label values. Export the cleaned CSV.
4. **Load:** Create the `finance` database and import the cleaned data into `credit_card_translation`.
5. **Analyse:** Use SQL to compare counts, amounts and flag rates by category, state and other dimensions.
6. **Visualise:** Refresh the Power BI report and compare dashboard measures with SQL results under matching filters.
7. **Recommend:** Use the findings to propose review priorities and validate any proposed controls with investigation outcomes.

## Key findings

| Category | Transactions | Flagged | Flag rate |
| --- | ---: | ---: | ---: |
| shopping_net | 97,543 | 1,713 | 1.76% |
| misc_net | 63,287 | 915 | 1.45% |
| grocery_pos | 123,638 | 1,743 | 1.41% |
| shopping_pos | 116,672 | 843 | 0.72% |
| gas_transport | 131,659 | 618 | 0.47% |

- **Category rates:** Online shopping has the highest flag rate. Grocery point-of-sale has the largest flagged count.
- **Transaction size:** Flagged transactions average $531.32, compared with $67.67 for unflagged transactions.
- **High-value activity:** The $500-and-above band contains 15,631 transactions and 3,648 flags. Its flag rate is 23.34%.
- **Geography:** Texas has the largest transaction amount at approximately $6.80M. A high amount can reflect transaction volume.
- **Time:** December 2019 has the largest monthly transaction count at 141,060.

These are descriptive patterns in the supplied labels. They do not establish causation or confirmed financial loss.

## Metric definitions

| Measure | Definition |
| --- | --- |
| Transactions | Number of transaction rows |
| Flagged transactions | Rows where `is_fraud = 'Yes'` |
| Flag rate | Flagged transactions divided by all transactions in the same group |
| Total amount | Sum of `amt` |
| Flagged amount | Sum of `amt` for rows labelled Yes |
| Flagged amount share | Flagged amount divided by total amount |
| Average transaction value | Total amount divided by transaction count |

### Dashboard interpretation

- The dashboard card labelled **Total Customers** displays approximately 1.297M, which matches the transaction row count. The cleaned file contains 983 distinct card identifiers. A verified customer identifier is needed for a customer count.
- The gender fraud visual displays percentages that sum to 100%. The within-group flag rates are approximately 0.53% for F and 0.64% for M. Use a bar chart with group counts and rates for clarity.
- Verify the measure behind the line labelled **Fraud by year and month**. Its scale resembles total transaction counts. Label the visual with the measure it actually displays.

## Repository structure

```text
Credit_Cards_Financial_Analytics/
├── Assets/
│   └── Dashboard/
│       ├── Screenshot 2026-12-30 204449.png
│       └── Screenshot 2026-12-30 204503.png
├── Data/
│   ├── Raw/
│   │   └── credit_card_transactions.csv
│   └── Cleaned/
│       └── credit_card_transactions_cleaned.csv
├── Jupyter_Notebook/
│   ├── Finance_Data_Understanding.ipynb
│   └── Finance_Data_Cleaning.ipynb
├── MySQL/
│   ├── Create_Tables.sql
│   ├── Load_Data.sql
│   └── Finance_Analysis.sql
├── Power_BI/
│   └── Credit_Card_Transaction_Analysis.pbix
├── report/
│   └── Credit_Card_Financial_Analytics_Report.pdf
└── README.md
```

## Project files

| File | Purpose |
| --- | --- |
| [Data understanding](Jupyter_Notebook/Finance_Data_Understanding.ipynb) | Explore shape, types, nulls and distributions |
| [Data cleaning](Jupyter_Notebook/Finance_Data_Cleaning.ipynb) | Transform fields and export the cleaned CSV |
| [Create tables](MySQL/Create_Tables.sql) | Define the transaction table |
| [Load data](MySQL/Load_Data.sql) | Import the cleaned CSV into MySQL |
| [Finance analysis](MySQL/Finance_Analysis.sql) | Run transaction and fraud aggregation queries |
| [Power BI report](Power_BI/Credit_Card_Transaction_Analysis.pbix) | Interactive dashboard file |
| [Detailed PDF report](report/Credit_Card_Financial_Analytics_Report.pdf) | Methodology, findings and recommendations |

## Run locally

### 1. Python and Jupyter

Install the dependencies and start Jupyter.

```bash
python -m pip install pandas numpy jupyter
jupyter notebook
```

Update the file paths in both notebooks to your local project directory. Run the understanding notebook first, followed by the cleaning notebook. Check the exported row count, transaction IDs and `is_fraud` values.

### 2. MySQL

1. Create a database named `finance`.
2. Run `MySQL/Create_Tables.sql`.
3. Update the CSV path in `MySQL/Load_Data.sql`. Check line endings and enable local infile in the client and server if required.
4. Load the cleaned data into `credit_card_translation`. Verify column order and row counts.
5. Run `MySQL/Finance_Analysis.sql` after reviewing the count correction below.

For exact monetary sums, consider changing `amt` from FLOAT to DECIMAL(14,2). Keep sensitive card identifiers as text or, preferably, use tokens in a restricted analytical dataset.

### 3. Power BI

Open the PBIX in Power BI Desktop. Update the data source in Power Query for your environment, refresh, and check the measures against SQL using the same filters.

## SQL validation

The final two queries in the supplied SQL script use a COUNT expression with an ELSE 0 branch. Both 1 and 0 are non-null, so the expression counts all rows. Use a sum of conditional values for the flagged count.

```sql
SELECT
    category,
    COUNT(*) AS transactions,
    SUM(CASE WHEN is_fraud = 'Yes' THEN 1 ELSE 0 END) AS flagged,
    ROUND(
        100.0 * SUM(CASE WHEN is_fraud = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS flag_rate_pct
FROM credit_card_translation
GROUP BY category
ORDER BY flag_rate_pct DESC;
```

This example returns aggregate counts and rates. Use a verified, permitted identifier for repeat-customer analysis. Full names can collide.

## Business recommendations

- Investigate high-rate categories using transaction counts, amounts and confirmed review outcomes.
- Evaluate high-value alerts in a controlled pilot. Track false positives, missed cases and review workload.
- Show numerator and denominator alongside rates in the dashboard.
- Separate transaction counts, distinct cards and verified customer counts.
- Reconcile SQL and Power BI measures before using them in decisions.

## Data privacy and limitations

The supplied data contains card numbers, names, addresses and dates of birth. Keep raw and cleaned transaction files in a restricted location. A PBIX may also contain imported data. Review and redact or tokenize sensitive information before sharing any file publicly.

The source provenance and label-generation method are not documented in the supplied project. Confirm permission to use and distribute the data. The analysis is historical and descriptive. No predictive model or confirmed loss analysis was developed.

For a public repository, consider excluding sensitive data and large local files from Git.

```gitignore
Data/Raw/
Data/Cleaned/
*.pbix
.ipynb_checkpoints/
__pycache__/
```

Publish a sanitised sample or aggregated data only when permitted. If you choose to distribute a reviewed PBIX, check your hosting limits and consider Git LFS.
