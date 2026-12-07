
# Data Cleaning and Transformation Decisions

## Objective

Convert the raw banking transaction data into a structured, typed dataset suitable for dimensional modelling and business analysis.

## Source Table

`STG_BANKING_TRANSACTIONS`

## Target Table

`CLEAN_BANKING_TRANSACTIONS`

## 1. Preserve the Source

The staging table was retained as the raw imported representation.

Cleaning and transformation were performed separately so that the original imported values remained available for comparison.

## 2. Transaction Date

The source date format was `YYYY-MM-DD`.

Dates were converted using an explicit Oracle date format:

`TO_DATE(TRIM(TRANSACTION_DATE), 'FXYYYY-MM-DD')`

## 3. Numeric Conversion

Numeric source fields were converted into NUMBER columns.

These included:
- Transaction amount
- Account balance
- Credit score
- Has-loan indicator
- EMI amount
- Fraud indicator
- Transaction hour

## 4. Loan Type Normalisation

The source included the literal text `None`.

The cleaning logic mapped this value to SQL NULL.

The following business distinctions were retained:

| Condition | Loan type status |
|---|---|
| Customer has no loan | NOT_APPLICABLE |
| Customer has a loan but no loan type | MISSING |
| Customer has a loan and a loan type | Available loan type |

This prevented missing loan information from being confused with customers who did not have a loan.

## 5. Credit Score Validation

The selected validation range was 300–850.

- Values within the range were marked VALID.
- Values outside the range were marked OUT_OF_RANGE.
- Original score values were preserved.

A total of 45,050 records had scores above 850.

These records were not automatically deleted or changed.

## 6. Transaction Hour Validation

Valid transaction hours were defined as 0 through 23.

The cleaning process retained a transaction hour status field to distinguish valid and invalid values.

The source profiling found the transaction hour values within the valid range.

## 7. Transaction Status

All source transaction statuses were retained.

The project did not remove:
- Failed transactions
- Reversed transactions
- Pending transactions

These statuses are useful for operational analysis.

## 8. Fraud Labels

The `IS_FRAUD` field was retained as supplied by the source dataset.

The project does not claim that these labels represent independently verified fraud incidents.

## 9. Record Retention

No automatic record deletion was applied.

The source, clean, and fact table counts were maintained at 550,000 records.

## 10. Cleaning Outcome

The cleaning workflow produced a typed transaction table for dimensional modelling.

The transformation retained missing loan-type information as a documented category rather than discarding affected transactions.
