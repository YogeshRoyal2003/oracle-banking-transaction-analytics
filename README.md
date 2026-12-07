
# Banking Transaction Analytics using Oracle SQL

An end-to-end banking transaction analytics project built using Oracle Database 26ai Free and Oracle SQL. The project processes 550,000 banking transaction records, applies data quality checks, transforms the data into a dimensional model, and uses analytical SQL to investigate transaction activity, customer behaviour, payment channels, regional patterns, loan categories, and source-provided fraud labels.

## Project Overview

This project simulates a banking analytics workflow in which transaction data is prepared for reporting and business analysis.

The workflow includes:

1. Dataset inspection and data profiling.
2. Staging table creation and CSV import.
3. Data cleaning and transformation.
4. Advanced data quality validation.
5. Star schema design.
6. Fact and dimension table loading.
7. Business analysis using Oracle SQL.
8. Advanced SQL using CTEs and window functions.
9. Query performance investigation using execution plans and indexes.
10. Reusable reporting views.
11. Final data reconciliation and validation.

## Project Metrics

| Metric | Value |
|---|---:|
| Source records | 550,000 |
| Staging records | 550,000 |
| Clean records | 550,000 |
| Fact table records | 550,000 |
| Distinct customers | 79,916 |
| Distinct transaction dates | 1,827 |
| Distinct transaction times | 1,440 |
| Dimension tables | 10 |
| Reporting views | 6 |
| Total transaction amount | 16,448,901,663.56 |
| Fraud-labelled records | 4,873 |
| Non-fraud-labelled records | 545,127 |

The transaction amount is the sum of the source transaction amounts represented in the fact table. It should not be interpreted as bank revenue, profit, or outstanding deposits.

## Technology Stack

- Oracle Database 26ai Free
- Oracle SQL Developer
- Oracle SQL
- Docker
- Git
- GitHub

## Dataset Description

The project uses an Indian banking transactions dataset containing 550,000 records and 20 columns.

The dataset covers transaction information such as:

- Transaction and customer identifiers
- Transaction date and time
- Account type
- Transaction type and direction
- Transaction amount and account balance
- Merchant category
- State
- Credit score
- Loan information and EMI amount
- Transaction status
- Transaction channel
- KYC status
- Source-provided fraud label
- Transaction hour

The recorded transaction date range is 2019-01-01 to 2024-01-01.

## Database Design

The project uses a star schema consisting of one central fact table and ten dimension tables.

### Fact Table

`FACT_BANKING_TRANSACTIONS`

Contains transaction-level records, dimensional keys, and analytical measures.

Measures and attributes include:

- Transaction amount
- Account balance
- Credit score
- EMI amount
- Fraud label
- Credit score status
- Transaction hour status

### Dimension Tables

| Dimension | Purpose |
|---|---|
| DIM_DATE | Calendar attributes |
| DIM_TIME | Transaction time and hour |
| DIM_CUSTOMER | Customer identification |
| DIM_ACCOUNT_TYPE | Account categories |
| DIM_TRANSACTION_TYPE | Transaction type, direction and merchant category |
| DIM_GEOGRAPHY | State information |
| DIM_CHANNEL | Transaction channels |
| DIM_TRANSACTION_STATUS | Transaction status |
| DIM_KYC_STATUS | KYC categories |
| DIM_LOAN | Loan status and loan type |

## Data Preparation and Quality Checks

The source CSV was first imported into `STG_BANKING_TRANSACTIONS`, where columns were stored as text.

The data was transformed into `CLEAN_BANKING_TRANSACTIONS` using Oracle SQL.

Key preparation decisions included:

- Converting transaction dates into Oracle DATE values.
- Converting numeric fields into NUMBER values.
- Trimming and normalising source values.
- Converting the literal source value `None` in loan type to SQL NULL.
- Distinguishing customers with no loan from customers whose loan type is missing.
- Preserving transaction statuses rather than deleting failed, reversed, or pending transactions.
- Preserving credit scores outside the selected 300–850 validation range while flagging them.
- Retaining source fraud labels without treating them as independently verified fraud findings.

### Data Quality Results

| Check | Result |
|---|---:|
| Invalid transaction amounts | 0 |
| Negative account balances | 0 |
| Negative EMI amounts | 0 |
| No-loan records with EMI | 0 |
| Loans without valid EMI | 0 |
| No-loan records with a loan type | 0 |
| Existing loans with missing loan type | 19,422 |
| Invalid directions or statuses | 0 |
| Invalid transaction hours or time formats | 0 |
| Duplicate transaction IDs in source profiling | 0 |

The 19,422 existing-loan records with missing loan types were retained and identified separately rather than silently discarded.

## Business Analysis

The project includes SQL analysis of:

- Overall transaction KPIs
- Transaction status distribution
- Monthly transaction trends
- Payment channel activity
- State-level transaction activity
- Account type distribution
- Debit and credit activity
- Transaction type analysis
- Top customers by transaction value
- Loan category distribution
- Fraud-label distribution across channels

The analysis is implemented in:

`sql/09_banking_business_analysis.sql`

## Advanced Oracle SQL

Advanced analysis includes:

- Common Table Expressions (CTEs)
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- NTILE()
- Running totals
- Moving averages
- Month-over-month comparisons
- Customer contribution analysis
- Conditional aggregation
- Customer segmentation
- State-level ranking

SQL scripts:

- `sql/10_advanced_oracle_sql.sql`
- `sql/11_advanced_banking_analysis.sql`

## Performance Tuning

The project investigates query execution plans and index usage.

Activities include:

- Inspecting indexes through USER_INDEXES.
- Inspecting index columns through USER_IND_COLUMNS.
- Gathering optimizer statistics using DBMS_STATS.
- Generating execution plans with EXPLAIN PLAN.
- Reviewing plans with DBMS_XPLAN.DISPLAY.
- Creating or verifying an index on the fact table's DATE_KEY.
- Comparing optimizer plans before and after index creation.

The project does not assume that creating an index automatically improves performance. Oracle's optimizer may choose a full table scan when it estimates that to be more efficient.

## Reporting Views

Six reusable Oracle SQL views were created:

| View | Purpose |
|---|---|
| VW_BANKING_OVERALL_KPIS | Overall transaction metrics |
| VW_BANKING_MONTHLY_REPORT | Monthly transaction reporting |
| VW_BANKING_CHANNEL_REPORT | Channel-level reporting |
| VW_BANKING_STATE_REPORT | State-level reporting |
| VW_BANKING_STATUS_REPORT | Transaction status reporting |
| VW_BANKING_CUSTOMER_REPORT | Customer-level reporting |

These views simplify access to frequently used analytical results.

## Final Validation

The final validation stage checks:

- Record counts across staging, clean, and fact tables.
- Transaction ID uniqueness.
- Null transaction identifiers.
- Referential integrity across all ten dimensions.
- Transaction amount reconciliation.
- Debit and credit totals.
- Transaction status counts.
- Fraud-label counts.
- Dimension table record counts.
- Reporting view totals.
- Database object validity.

The expected fact table count is 550,000 records.

## Repository Structure

```text
oracle-banking-transaction-analytics/
│
├── dataset/
│   └── raw/
│
├── sql/
│
├── documentation/
│
├── screenshots/
│
├── README.md
└── .gitignore
```

## How to Run the Project

### Prerequisites

- Oracle Database 26ai Free
- Oracle SQL Developer
- Docker, if using the database container setup
- Git

### Database Setup

1. Start the Oracle Database container, if using Docker.
2. Connect to the `FREEPDB1` service using SQL Developer.
3. Connect using the `BANKING_ANALYTICS` schema.
4. Run the schema verification script.

### Execution Order

Run the scripts in the following order:

1. `00_schema_verification.sql`
2. `01_create_staging_table.sql`
3. Import the source CSV into `STG_BANKING_TRANSACTIONS`.
4. `02_data_profiling.sql`
5. Run the cleaning and transformation SQL used to populate `CLEAN_BANKING_TRANSACTIONS`.
6. `04_advanced_data_quality_checks.sql`
7. `05_create_dimension_tables.sql`
8. `06_populate_dimension_tables.sql`
9. `07_create_fact_table.sql`
10. `08_load_fact_table.sql`
11. `09_banking_business_analysis.sql`
12. `10_advanced_oracle_sql.sql`
13. `11_advanced_banking_analysis.sql`
14. `12_performance_tuning.sql`
15. `13_create_reporting_views.sql`
16. `14_final_validation.sql`

Run the CSV import after creating the staging table and before running the profiling and transformation steps.

## Important Analytical Limitations

- The dataset is treated as a source dataset for portfolio analysis, not as verified operational banking data.
- Fraud indicators represent source-provided labels, not independently confirmed fraudulent transactions.
- A first transaction observed in this dataset does not necessarily mean the customer newly opened a bank account.
- Transaction amount totals are not equivalent to bank revenue or profit.
- Credit scores outside the selected validation range are flagged rather than automatically corrected.
- Missing loan types are distinguished from customers who do not have loans.

## Skills Demonstrated

- Oracle SQL
- Data profiling
- Data cleaning and transformation
- Data quality validation
- Relational database design
- Star schema modelling
- Primary and foreign key relationships
- Joins and aggregations
- Subqueries and CTEs
- Analytic and window functions
- Customer segmentation
- Business reporting
- Execution plan analysis
- Indexing and optimizer statistics
- SQL views
- Data reconciliation
- Git and GitHub

## Project Outcome

Developed an end-to-end Oracle SQL banking transaction analytics project using 550,000 transaction records.

The project demonstrates the complete workflow from raw CSV ingestion and data quality assessment through dimensional modelling, advanced SQL analysis, reusable reporting views, performance investigation, and final data validation.

---

**Author:** Yogesh Royal  
**GitHub:** https://github.com/YogeshRoyal2003
