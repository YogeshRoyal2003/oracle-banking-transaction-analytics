
# Data Profiling Results

## Objective

Perform initial data profiling on the banking transactions dataset to understand its structure, completeness, value ranges, and potential data quality issues before transformation.

## Source Table

`STG_BANKING_TRANSACTIONS`

## Dataset Size

- Total records: 550,000
- Total columns: 20
- Distinct customers: 79,916
- Distinct transaction dates: 1,827
- Distinct transaction times: 1,440

## Date Profile

- Earliest date: 2019-01-01
- Latest date: 2024-01-01
- Source date format: YYYY-MM-DD

## Numeric Profile

| Column | Minimum | Maximum |
|---|---:|---:|
| Transaction amount | 2.40 | 10,000,000 |
| Account balance | 500 | 5,000,000 |
| Credit score | 300 | 899 |
| Transaction hour | 0 | 23 |

Average transaction amount: approximately 29,907.09.

## Uniqueness Checks

- No duplicate transaction IDs were identified during source profiling.
- Customer IDs were not unique because customers can have multiple transactions.
- Transaction dates and times naturally repeat.

## Categorical Profile

Account type, transaction type, transaction direction, transaction status, channel, KYC status, loan status, and fraud-label distributions were inspected.

The detailed category counts are recorded in `dataset_inspection.md`.

## Missing Value Investigation

The loan type column required special attention.

The source contained the literal string `None` in some rows. This is not equivalent to an Oracle SQL NULL value.

Consequently, checking only `TRIM(LOAN_TYPE) IS NULL` did not identify all missing loan types.

The cleaning process therefore normalised the text value `None` and distinguished:
- Customers without a loan.
- Customers with an existing loan and a missing loan type.
- Customers with an existing loan and a known loan type.

There were 19,422 existing-loan records with missing loan types.

## Additional Observations

- 45,050 credit score records were above the selected 850 upper validation threshold.
- Transaction hours were within the 0–23 range.
- Fraud-labelled records: 4,873.
- Non-fraud-labelled records: 545,127.
- Transaction amounts and account balances did not contain negative values in the profiling checks.

## Profiling Outcome

The dataset was suitable for the planned analytical workflow after applying documented cleaning and validation rules.

No source records were automatically discarded as part of the cleaning strategy. The transformation retained all 550,000 records.
