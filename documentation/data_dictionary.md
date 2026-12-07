
# Banking Transaction Analytics — Data Dictionary

## Fact Table: FACT_BANKING_TRANSACTIONS

| Column | Description |
|---|---|
| TRANSACTION_ID | Unique transaction identifier |
| DATE_KEY | Reference to DIM_DATE |
| TIME_KEY | Reference to DIM_TIME |
| CUSTOMER_KEY | Reference to DIM_CUSTOMER |
| ACCOUNT_TYPE_KEY | Reference to DIM_ACCOUNT_TYPE |
| TRANSACTION_TYPE_KEY | Reference to DIM_TRANSACTION_TYPE |
| GEOGRAPHY_KEY | Reference to DIM_GEOGRAPHY |
| CHANNEL_KEY | Reference to DIM_CHANNEL |
| STATUS_KEY | Reference to DIM_TRANSACTION_STATUS |
| KYC_STATUS_KEY | Reference to DIM_KYC_STATUS |
| LOAN_KEY | Reference to DIM_LOAN |
| TRANSACTION_AMOUNT | Transaction amount |
| ACCOUNT_BALANCE | Account balance |
| CREDIT_SCORE | Credit score |
| CREDIT_SCORE_STATUS | Credit score validation status |
| EMI_AMOUNT | EMI amount |
| IS_FRAUD | Source-provided fraud indicator |
| TRANSACTION_HOUR_STATUS | Transaction hour validation status |

## Dimension Tables

### DIM_DATE
Contains date key, full date, year, quarter, month, month name, day, and day name.

### DIM_TIME
Contains time key, time value, hour, and minute.

### DIM_CUSTOMER
Contains customer surrogate key and customer identifier.

### DIM_ACCOUNT_TYPE
Contains account type categories.

### DIM_TRANSACTION_TYPE
Contains transaction type, direction, and merchant category combinations.

### DIM_GEOGRAPHY
Contains state information.

### DIM_CHANNEL
Contains transaction channel categories.

### DIM_TRANSACTION_STATUS
Contains transaction status categories.

### DIM_KYC_STATUS
Contains KYC status categories.

### DIM_LOAN
Contains loan status, loan type, and loan type status.

## Source Data Types

The staging table stores imported CSV values as VARCHAR2 fields.

The clean table converts dates and numeric values into appropriate Oracle data types.
