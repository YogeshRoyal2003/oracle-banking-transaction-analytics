
# Advanced Oracle SQL Analysis

## Objective

Apply advanced Oracle SQL features to analyse customer activity, transaction trends, and business performance.

## SQL Concepts Used

### 1. Common Table Expressions

Used WITH clauses to divide complex queries into readable logical steps.

### 2. Ranking Functions

Used:
- ROW_NUMBER()
- RANK()
- DENSE_RANK()

Applied to rank customers based on transaction activity and value.

### 3. Running Totals

Used SUM() OVER() with an ordered window to calculate cumulative transaction amounts.

### 4. Month-over-Month Analysis

Used LAG() to compare a month's transaction amount with the previous month's amount.

### 5. Moving Averages

Used AVG() OVER() with a three-row rolling window to calculate a three-month moving average.

### 6. Customer Contribution

Calculated customer transaction value contributions and cumulative percentages using analytic SUM functions.

### 7. Customer Segmentation

Used NTILE(4) to divide customers into four groups based on transaction value.

### 8. Conditional Aggregation

Used CASE expressions inside aggregate functions to compare transaction statuses across channels.

### 9. State Ranking

Ranked states using transaction amounts and fraud-label percentages.

### 10. Preferred Transaction Type

Used ROW_NUMBER() with PARTITION BY to identify each customer's most frequently used transaction type.

## Main SQL Functions

| Function | Application |
|---|---|
| WITH | Common Table Expressions |
| ROW_NUMBER | Sequential ranking |
| RANK | Ranking with gaps for ties |
| DENSE_RANK | Ranking without gaps |
| LAG | Previous-row comparison |
| NTILE | Data segmentation |
| SUM OVER | Running totals and cumulative metrics |
| AVG OVER | Moving averages |
| CASE | Conditional logic |
| NULLIF | Division-by-zero protection |

## Outcome

The advanced SQL exercises demonstrate how Oracle analytical functions can support customer segmentation, trend analysis, rankings, cumulative calculations, and comparisons across business categories.
