
# Star Schema Design

## Objective

Organise the banking transaction data into a dimensional model to support reporting, aggregation, and analytical SQL queries.

## Fact Table

`FACT_BANKING_TRANSACTIONS`

The fact table stores transaction-level records and references the related dimension tables through foreign keys.

### Fact Table Measures and Attributes

- TRANSACTION_ID
- DATE_KEY
- TIME_KEY
- CUSTOMER_KEY
- ACCOUNT_TYPE_KEY
- TRANSACTION_TYPE_KEY
- GEOGRAPHY_KEY
- CHANNEL_KEY
- STATUS_KEY
- KYC_STATUS_KEY
- LOAN_KEY
- TRANSACTION_AMOUNT
- ACCOUNT_BALANCE
- CREDIT_SCORE
- CREDIT_SCORE_STATUS
- EMI_AMOUNT
- IS_FRAUD
- TRANSACTION_HOUR_STATUS

Transaction ID is the primary key of the fact table.

## Dimension Tables

| Dimension | Purpose | Record count |
|---|---|---:|
| DIM_DATE | Calendar and date attributes | 1,827 |
| DIM_TIME | Time and hour attributes | 1,440 |
| DIM_CUSTOMER | Customer identifiers | 79,916 |
| DIM_ACCOUNT_TYPE | Account categories | 5 |
| DIM_TRANSACTION_TYPE | Transaction type, direction and merchant category combinations | 240 |
| DIM_GEOGRAPHY | State information | 10 |
| DIM_CHANNEL | Transaction channels | 6 |
| DIM_TRANSACTION_STATUS | Transaction statuses | 4 |
| DIM_KYC_STATUS | KYC categories | 3 |
| DIM_LOAN | Loan status and loan type combinations | 8 |

## Dimension Key Strategy

Surrogate keys were used for the dimensions that require generated keys.

The date and time dimensions use date and time keys derived from their corresponding values.

The fact table stores the keys needed to join to the dimensions.

## Grain

The intended grain of the fact table is one row per transaction.

The transaction identifier uniquely identifies the transaction record.

## Relationship Design

The fact table references all ten dimension tables.

This allows analysts to aggregate transaction measures by:
- Date
- Time
- Customer
- Account type
- Transaction type
- State
- Channel
- Transaction status
- KYC status
- Loan category

## Model Outcome

The star schema contains:
- 1 fact table
- 10 dimension tables
- 550,000 fact records

The model supports multi-dimensional transaction analysis through joins between the fact table and its dimensions.
