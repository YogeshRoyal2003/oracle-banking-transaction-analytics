
# Dataset Inspection

## 1. Dataset Overview

Dataset: Indian Banking Transactions

Source file: `indian_banking_transactions.csv`

Total records: 550,000

Total columns: 20

Date range: 2019-01-01 to 2024-01-01

The dataset contains banking transaction records covering customers, account categories, transaction types, transaction amounts, payment channels, geographical information, loan details, KYC status, and source-provided fraud labels.

## 2. Column Description

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| customer_id | Customer identifier |
| transaction_date | Date of transaction |
| transaction_time | Time of transaction |
| account_type | Customer account category |
| transaction_type | Transaction method or type |
| transaction_amount | Transaction amount |
| transaction_direction | Debit or credit |
| account_balance | Account balance associated with the record |
| merchant_category | Merchant classification |
| state | State associated with the transaction |
| credit_score | Customer credit score |
| has_loan | Indicates whether the customer has a loan |
| loan_type | Loan category |
| emi_amount | EMI amount |
| transaction_status | Transaction processing status |
| channel | Transaction channel |
| kyc_status | KYC verification status |
| is_fraud | Source-provided fraud indicator |
| transaction_hour | Hour associated with the transaction |

## 3. Dataset Profile

| Attribute | Observed value |
|---|---:|
| Total records | 550,000 |
| Total columns | 20 |
| Distinct customers | 79,916 |
| Distinct transaction dates | 1,827 |
| Distinct transaction times | 1,440 |
| Earliest transaction date | 2019-01-01 |
| Latest transaction date | 2024-01-01 |

## 4. Account Type Distribution

| Account type | Records |
|---|---:|
| Savings | 219,651 |
| Current | 137,648 |
| Salary | 110,067 |
| NRI | 43,746 |
| Fixed Deposit | 38,888 |
| Total | 550,000 |

## 5. Transaction Type Distribution

| Transaction type | Records |
|---|---:|
| UPI | 153,986 |
| IMPS | 77,038 |
| NEFT | 66,615 |
| POS | 60,278 |
| ATM_Withdrawal | 55,106 |
| Net_Banking | 38,458 |
| RTGS | 32,964 |
| Auto_Debit | 27,418 |
| Cheque | 21,711 |
| Credit_Card | 16,426 |
| Total | 550,000 |

## 6. Transaction Direction

| Direction | Records |
|---|---:|
| Debit | 370,394 |
| Credit | 179,606 |
| Total | 550,000 |

## 7. Transaction Status

| Status | Records |
|---|---:|
| Success | 506,247 |
| Failed | 21,905 |
| Reversed | 11,019 |
| Pending | 10,829 |
| Total | 550,000 |

## 8. Transaction Channel

| Channel | Records |
|---|---:|
| Mobile_App | 208,368 |
| Web | 121,010 |
| ATM | 66,177 |
| POS_Terminal | 60,853 |
| Branch | 54,957 |
| API | 38,635 |
| Total | 550,000 |

## 9. KYC Distribution

| KYC status | Records |
|---|---:|
| Verified | 483,457 |
| Pending | 44,288 |
| Expired | 22,255 |
| Total | 550,000 |

## 10. Fraud Label Distribution

| Source label | Records |
|---|---:|
| 0 | 545,127 |
| 1 | 4,873 |
| Total | 550,000 |

The fraud indicator is treated as a label supplied by the source dataset. It is not treated as an independently verified fraud determination.

## 11. Loan Information

| Loan attribute | Records |
|---|---:|
| Has loan = 0 | 357,712 |
| Has loan = 1 | 192,288 |

Loan type distribution among records with an existing loan:

| Loan type | Records |
|---|---:|
| Personal | 47,810 |
| Home | 38,252 |
| Auto | 29,219 |
| Business | 28,863 |
| Education | 19,074 |
| Gold | 9,648 |
| Missing | 19,422 |
| Total | 192,288 |

The source also contains `None` as a literal text value for some missing loan types.

## 12. Numeric Data Profile

| Attribute | Observed value |
|---|---:|
| Minimum transaction amount | 2.40 |
| Maximum transaction amount | 10,000,000 |
| Average transaction amount | Approximately 29,907.09 |
| Minimum account balance | 500 |
| Maximum account balance | 5,000,000 |
| Credit score minimum | 300 |
| Credit score maximum | 899 |
| Transaction hour minimum | 0 |
| Transaction hour maximum | 23 |

## 13. Initial Observations

- The dataset contains 550,000 transaction records.
- There are 79,916 distinct customers.
- UPI is the most frequent transaction type.
- Savings is the largest account type category.
- Mobile_App is the most frequent transaction channel.
- Most records have a successful transaction status.
- Some existing-loan records have missing loan types.
- The dataset contains source-provided fraud labels.

## 14. Inspection Outcome

The dataset was inspected before importing it into Oracle Database.

The 20 source columns were mapped to the staging table structure. The data was subsequently imported into `STG_BANKING_TRANSACTIONS` for SQL-based profiling and transformation.
