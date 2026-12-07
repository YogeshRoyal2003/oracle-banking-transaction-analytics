# Data Cleaning Decisions — Banking Transaction Analytics

## 1. Raw Dataset

- Source records: 550,000
- Columns: 20
- Duplicate transaction IDs: 0
- Missing transaction IDs: 0
- Missing customer IDs: 0
- Date range: 2019-01-01 to 2024-01-01

## 2. Cleaning Decisions

| Data issue | Decision |
|---|---|
| Duplicate transaction IDs | No duplicates identified |
| Missing customer IDs | None identified |
| Date format | Convert YYYY-MM-DD to Oracle DATE |
| Numeric columns | Convert to appropriate NUMBER data types |
| Loan type marker | Convert literal 'None' to NULL |
| No-loan records | Treat loan type as not applicable |
| Existing loans with missing loan type | Retain and flag |
| Transaction statuses | Preserve all statuses |
| Fraud labels | Preserve both 0 and 1 |
| Transaction amounts | Retain positive amounts and investigate invalid values |

## 3. Important Business Rules

- The original staging table will remain unchanged.
- The clean table will be created separately.
- Missing loan type for customers without loans is not treated as a data-quality error.
- Missing loan type for customers with loans will be flagged.
- Failed, reversed, and pending transactions will not be automatically deleted.
- Fraud-labelled transactions will be retained for analysis.

## 4. Objective

Prepare a clean, validated banking transaction dataset suitable for customer analysis, transaction analysis, financial reporting, and fraud-pattern investigation.