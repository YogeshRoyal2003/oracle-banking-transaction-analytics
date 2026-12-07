
# Banking Analytics Reporting Views

## Overview

Six reusable Oracle SQL views were created to simplify access to commonly required banking analytics.

## 1. VW_BANKING_OVERALL_KPIS

Provides:
- Total transactions
- Unique customers
- Total transaction amount
- Average transaction amount
- Highest transaction amount
- Average account balance
- Fraud-labelled transaction count
- Fraud-label percentage

## 2. VW_BANKING_MONTHLY_REPORT

Provides:
- Year
- Month
- Month name
- Transaction count
- Monthly active customers
- Total transaction amount
- Average transaction amount
- Fraud-labelled transaction count

## 3. VW_BANKING_CHANNEL_REPORT

Provides:
- Channel
- Total transactions
- Unique customers
- Total transaction amount
- Average transaction amount
- Fraud-labelled transaction count
- Fraud-label percentage

## 4. VW_BANKING_STATE_REPORT

Provides:
- State
- Total transactions
- Unique customers
- Total transaction amount
- Average transaction amount
- Fraud-labelled transaction count
- Fraud-label percentage

## 5. VW_BANKING_STATUS_REPORT

Provides:
- Transaction status
- Transaction count
- Total transaction amount
- Average transaction amount
- Percentage of total transactions

## 6. VW_BANKING_CUSTOMER_REPORT

Provides:
- Customer ID
- Transaction count
- Total transaction amount
- Average transaction amount
- Highest transaction amount
- Last transaction date
- Fraud-labelled transaction count

## Validation

Views were checked using:
- USER_VIEWS
- USER_OBJECTS
- USER_ERRORS

The overall, monthly, channel, and state views were also checked against fact-table totals.

Expected overall transaction count: 550,000.

Expected distinct customer count: 79,916.

## Technical Concepts

- CREATE OR REPLACE VIEW
- Joins
- GROUP BY
- Aggregate functions
- Conditional aggregation
- Analytic functions
- Reusable SQL reporting
