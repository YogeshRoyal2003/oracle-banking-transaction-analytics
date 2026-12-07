
# Advanced Data Quality Checks

## Objective

Perform additional validation on the cleaned banking transaction records before loading the dimensional model.

## Source Table

`CLEAN_BANKING_TRANSACTIONS`

## Record Counts

- Clean records: 550,000
- Distinct customers: 79,916

## Validation Results

| Validation | Result |
|---|---:|
| Invalid transaction amounts | 0 |
| Negative account balances | 0 |
| Negative EMI amounts | 0 |
| No-loan records with EMI | 0 |
| Loans without valid EMI | 0 |
| No-loan records with loan type | 0 |
| Existing loans with missing loan type | 19,422 |
| Invalid directions or statuses | 0 |
| Invalid transaction hours or time formats | 0 |

## Transaction Amount Analysis

- 99th percentile transaction amount: 530,534.67
- Transactions at or above the 99th percentile: 5,500
- Total amount of these high-value transactions: 5,680,664,208.05

## Fraud Label Analysis

- Fraud-labelled records: 4,873
- Most common channel among fraud-labelled records: Mobile_App
- Most common transaction type among fraud-labelled records: UPI

These are descriptive observations about the supplied dataset labels. They do not establish actual fraud rates or causal relationships.

## Customer Activity

- Distinct customers: 79,916
- Average transactions per customer: 6.88
- Maximum transactions by one customer: 20

## Credit Score Validation

The selected validation range was 300–850.

A total of 45,050 records were above the upper threshold.

These values were retained and flagged rather than automatically modified.

## Outcome

The advanced quality checks did not identify invalid transaction amounts, negative balances, invalid EMI values, or invalid transaction direction and status values.

The 19,422 missing loan-type records were retained with a distinct missing status for further analysis.
