
# Banking Business Analysis

## Objective

Use Oracle SQL to investigate banking transaction patterns and produce information that could support operational and business reporting.

## Source

`FACT_BANKING_TRANSACTIONS` and its associated dimension tables.

## Analyses Performed

### 1. Overall Banking KPIs

Calculated:
- Total transactions
- Distinct customers
- Total transaction amount
- Average transaction amount
- Transaction value metrics
- Fraud-labelled transaction count

Verified dataset metrics:
- Total transactions: 550,000
- Distinct customers: 79,916
- Total transaction amount: 16,448,901,663.56
- Fraud-labelled transactions: 4,873

### 2. Transaction Status Analysis

Investigated transaction counts and transaction amounts by status.

Source distribution:

| Status | Records |
|---|---:|
| Success | 506,247 |
| Failed | 21,905 |
| Reversed | 11,019 |
| Pending | 10,829 |

### 3. Monthly Transaction Trends

Grouped transactions by year and month to examine:
- Monthly transaction counts
- Monthly transaction amounts
- Changes in activity over time
- Highest-volume periods

The detailed monthly ranking is available from the SQL analysis script and should be interpreted using the actual query output.

### 4. Channel Analysis

Compared transaction activity across:
- Mobile_App
- Web
- ATM
- POS_Terminal
- Branch
- API

The source dataset contains 208,368 Mobile_App records, making it the largest channel category by record count.

### 5. State-Level Analysis

Aggregated transaction counts and amounts by state.

The analysis supports comparison of geographical transaction activity.

### 6. Account Type Analysis

Investigated transaction activity across Savings, Current, Salary, NRI, and Fixed Deposit account categories.

Savings was the largest account type category by record count, with 219,651 records.

### 7. Debit and Credit Analysis

Compared debit and credit transactions.

| Direction | Records |
|---|---:|
| Debit | 370,394 |
| Credit | 179,606 |

### 8. Transaction Type Analysis

Compared transaction types including UPI, IMPS, NEFT, POS, ATM withdrawals, Net Banking, RTGS, Auto Debit, Cheque, and Credit Card.

UPI was the largest category by record count, with 153,986 records.

### 9. Customer Analysis

Ranked customers using transaction counts and transaction amounts.

The analysis supports identification of customers with higher transaction activity and value.

### 10. Loan Analysis

Compared records by loan status and loan category.

The analysis preserves the distinction between:
- No loan
- Known loan type
- Missing loan type for an existing loan

### 11. Fraud-Label Analysis

Compared source-provided fraud labels across transaction channels.

The analysis is descriptive and does not independently validate fraud.

## Business Analysis Outcome

The SQL analysis covers transaction performance, customer activity, channel usage, geography, account categories, payment types, loan information, and fraud-labelled records.

Detailed rankings and monthly findings should be taken from the executed SQL query outputs rather than inferred from overall dataset distributions.
