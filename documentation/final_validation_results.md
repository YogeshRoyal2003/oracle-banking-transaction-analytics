
# Final Data Validation and Reconciliation

## Project

Banking Transaction Analytics using Oracle SQL

## Dataset and Record Counts

| Layer | Expected record count |
|---|---:|
| Staging | 550,000 |
| Clean | 550,000 |
| Fact | 550,000 |

## Transaction Identifier Validation

Expected:
- Fact records: 550,000
- Unique transaction IDs: 550,000
- Duplicate transaction IDs: 0
- Null transaction IDs: 0

## Dimension Record Counts

| Dimension | Expected records |
|---|---:|
| DIM_DATE | 1,827 |
| DIM_TIME | 1,440 |
| DIM_CUSTOMER | 79,916 |
| DIM_ACCOUNT_TYPE | 5 |
| DIM_TRANSACTION_TYPE | 240 |
| DIM_GEOGRAPHY | 10 |
| DIM_CHANNEL | 6 |
| DIM_TRANSACTION_STATUS | 4 |
| DIM_KYC_STATUS | 3 |
| DIM_LOAN | 8 |

## Foreign-Key Lookup Validation

The fact table was checked against all ten dimension tables using LEFT JOIN operations.

Expected missing dimension lookups: 0 for every dimension.

## Transaction Amount Reconciliation

Expected fact table transaction amount:

16,448,901,663.56

The clean table and fact table totals should match.

## Transaction Status Validation

| Status | Expected records |
|---|---:|
| Success | 506,247 |
| Failed | 21,905 |
| Reversed | 11,019 |
| Pending | 10,829 |
| Total | 550,000 |

## Fraud-Label Validation

| Label | Expected records |
|---|---:|
| 0 | 545,127 |
| 1 | 4,873 |
| Total | 550,000 |

## Reporting View Validation

The overall KPI, monthly, channel, and state reporting views were compared with the fact table.

Expected transaction count across each complete reporting grouping: 550,000.

The customer report should contain 79,916 customer rows.

## Validation Conclusion

The project was designed to retain all 550,000 source transaction records through the staging, clean, and fact table layers.

Final reconciliation results should be recorded from the executed validation queries. Any mismatch should be investigated before marking the corresponding check as passed.
