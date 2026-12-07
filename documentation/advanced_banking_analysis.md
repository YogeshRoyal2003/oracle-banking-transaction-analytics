
# Advanced Banking Business Analysis

## Objective

Extend the initial banking analysis with additional customer, transaction, timing, value-band, loan, and fraud-label investigations.

## Analyses Implemented

### 1. Customer Value Segmentation

Applied an RFM-style approach using:
- Recency
- Transaction frequency
- Monetary transaction value

Customers were segmented using NTILE(4) and CASE expressions.

The recency reference date is the latest date available in the dataset, not the current date.

### 2. Monthly Active and New Customers

Calculated:
- Distinct active customers by month.
- First-observed transaction month for each customer.

A new customer in this analysis means a customer first observed in the available dataset. It does not confirm the customer's actual bank-account opening date.

### 3. Busiest Transaction Days and Hours

Grouped transaction records by weekday and transaction hour to identify the busiest day-and-hour combinations.

### 4. Transaction Amount Distribution

Grouped transaction values into the following bands:

- Below 1,000
- 1,000 to 9,999
- 10,000 to 49,999
- 50,000 to 99,999
- 100,000 to 499,999
- 500,000 and above

### 5. High-Value Transactions

Used PERCENTILE_CONT(0.99) to calculate the 99th percentile transaction amount.

Previously validated result:
- 99th percentile: 530,534.67
- Transactions at or above the threshold: 5,500
- Total amount of these transactions: 5,680,664,208.05

### 6. Fraud-Label Distribution by State and Channel

Grouped transaction records by state and channel to compare the distribution of source-provided fraud labels.

These labels are not independently verified fraud findings.

### 7. Loan Category Transaction Analysis

Compared transaction activity by:
- Loan status
- Loan type
- Loan type status

The analysis retains missing loan-type records as a separate category.

### 8. Customer Activity Segmentation

Grouped customers by transaction frequency:

- Very high activity: 15 or more transactions
- High activity: 10–14 transactions
- Medium activity: 5–9 transactions
- Low activity: Fewer than 5 transactions

## SQL Techniques

- Common Table Expressions
- NTILE()
- PERCENTILE_CONT()
- ROW_NUMBER()
- Conditional aggregation
- COUNT DISTINCT
- Date truncation
- GROUP BY
- Analytical functions

## Outcome

The advanced analysis extends the project beyond basic transaction summaries into customer segmentation, transaction timing, value distribution, and category-level analysis.

Detailed category rankings and query result values should be taken from the executed SQL outputs.
