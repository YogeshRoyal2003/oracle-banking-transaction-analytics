
# Oracle SQL Performance Tuning

## Objective

Investigate Oracle SQL execution plans, optimizer statistics, and index usage.

## Database

- Oracle Database 26ai Free
- Schema: BANKING_ANALYTICS
- Fact table: FACT_BANKING_TRANSACTIONS
- Fact records: 550,000

## 1. Existing Index Inspection

Reviewed database indexes using:

- USER_INDEXES
- USER_IND_COLUMNS

This identified existing indexes and their associated columns.

## 2. Optimizer Statistics

Used DBMS_STATS.GATHER_TABLE_STATS to gather table and index statistics.

Statistics were gathered for:
- FACT_BANKING_TRANSACTIONS
- DIM_DATE
- DIM_CHANNEL

## 3. Baseline Execution Plan

Generated an execution plan for a query filtering fact records by DATE_KEY and aggregating transaction values by channel.

Used:
- EXPLAIN PLAN
- DBMS_XPLAN.DISPLAY

The baseline plan was inspected before creating or verifying the date-key index.

## 4. Index Investigation

Index investigated:

`FACT_IX_BTX_DATE_KEY`

Table:

`FACT_BANKING_TRANSACTIONS`

Column:

`DATE_KEY`

The index was created only if an appropriate index was not already present.

## 5. Execution Plan Comparison

Generated another execution plan after index creation and statistics gathering.

The comparison examined whether Oracle selected:
- Full table access
- Index range access
- Table access by index row identifier
- Join operations
- Aggregation operations

## 6. Performance Interpretation

An index does not guarantee a faster query.

Oracle's cost-based optimizer chooses an execution strategy based on its estimates, statistics, and the expected cost of accessing the required records.

A full table scan may remain more efficient when a large proportion of the table is required.

## 7. Actual Timing

Actual before-and-after elapsed-time measurements should be reported only when recorded during execution.

No specific performance improvement percentage is claimed in this documentation.

## Outcome

The exercise demonstrates execution-plan inspection, optimizer statistics gathering, index investigation, and performance-analysis concepts in Oracle Database.
