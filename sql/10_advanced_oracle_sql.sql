--ADVANCED ORACLE SQL QUERIES
--Common Table Expressions (CTEs)
--A CTE lets you create a temporary named result inside a SQL query. It makes complex queries easier to read and maintain.
--Business question: Which states have the highest average transaction amount, considering only successful transactions?
WITH STATE_TRANSACTION_SUMMARY AS
(
    SELECT
        G.STATE,
        COUNT(*) AS TRANSACTION_COUNT,
        SUM(F.TRANSACTION_AMOUNT) AS TOTAL_AMOUNT,
        AVG(F.TRANSACTION_AMOUNT) AS AVERAGE_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_GEOGRAPHY G
        ON G.GEOGRAPHY_KEY = F.GEOGRAPHY_KEY
    JOIN DIM_TRANSACTION_STATUS S
        ON S.STATUS_KEY = F.STATUS_KEY
    WHERE S.TRANSACTION_STATUS = 'Success'
    GROUP BY G.STATE
)
SELECT
    STATE,
    TRANSACTION_COUNT,
    ROUND(TOTAL_AMOUNT, 2) AS TOTAL_AMOUNT,
    ROUND(AVERAGE_AMOUNT, 2) AS AVERAGE_AMOUNT
FROM STATE_TRANSACTION_SUMMARY
ORDER BY AVERAGE_AMOUNT DESC;

--Business question: Rank customers by their total transaction value.
WITH CUSTOMER_TOTALS AS
(
    SELECT
        C.CUSTOMER_ID,
        COUNT(*) AS TRANSACTION_COUNT,
        SUM(F.TRANSACTION_AMOUNT) AS TOTAL_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_CUSTOMER C
        ON C.CUSTOMER_KEY = F.CUSTOMER_KEY
    GROUP BY C.CUSTOMER_ID
)
SELECT
    CUSTOMER_ID,
    TRANSACTION_COUNT,
    ROUND(TOTAL_AMOUNT, 2) AS TOTAL_AMOUNT,

    ROW_NUMBER() OVER
        (ORDER BY TOTAL_AMOUNT DESC) AS ROW_NUM,

    RANK() OVER
        (ORDER BY TOTAL_AMOUNT DESC) AS CUSTOMER_RANK,

    DENSE_RANK() OVER
        (ORDER BY TOTAL_AMOUNT DESC) AS DENSE_CUSTOMER_RANK

FROM CUSTOMER_TOTALS
ORDER BY TOTAL_AMOUNT DESC;

--Calculate monthly transaction running totals
--A running total calculates the accumulated value over time.
--Business question: How does the cumulative transaction amount grow month by month?
WITH MONTHLY_TOTALS AS
(
    SELECT
        D.YEAR_NUMBER,
        D.MONTH_NUMBER,
        SUM(F.TRANSACTION_AMOUNT) AS MONTHLY_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_DATE D
        ON D.DATE_KEY = F.DATE_KEY
    GROUP BY
        D.YEAR_NUMBER,
        D.MONTH_NUMBER
)
SELECT
    YEAR_NUMBER,
    MONTH_NUMBER,
    ROUND(MONTHLY_AMOUNT, 2) AS MONTHLY_AMOUNT,

    ROUND(
        SUM(MONTHLY_AMOUNT) OVER
        (
            ORDER BY YEAR_NUMBER, MONTH_NUMBER
            ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
        ),
        2
    ) AS RUNNING_TOTAL

FROM MONTHLY_TOTALS
ORDER BY YEAR_NUMBER, MONTH_NUMBER;

--Calculate month-over-month growth using LAG()
--This is one of the most useful analytical SQL techniques.
--LAG() retrieves a value from a previous row without joining the table to itself.
--Business question: Did transaction value increase or decrease compared with the previous month?
WITH MONTHLY_TOTALS AS
(
    SELECT
        D.YEAR_NUMBER,
        D.MONTH_NUMBER,
        SUM(F.TRANSACTION_AMOUNT) AS MONTHLY_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_DATE D
        ON D.DATE_KEY = F.DATE_KEY
    GROUP BY
        D.YEAR_NUMBER,
        D.MONTH_NUMBER
),
PREVIOUS_MONTH AS
(
    SELECT
        YEAR_NUMBER,
        MONTH_NUMBER,
        MONTHLY_AMOUNT,

        LAG(MONTHLY_AMOUNT) OVER
        (
            ORDER BY YEAR_NUMBER, MONTH_NUMBER
        ) AS PREVIOUS_MONTH_AMOUNT

    FROM MONTHLY_TOTALS
)
SELECT
    YEAR_NUMBER,
    MONTH_NUMBER,

    ROUND(MONTHLY_AMOUNT, 2) AS CURRENT_MONTH_AMOUNT,

    ROUND(PREVIOUS_MONTH_AMOUNT, 2)
        AS PREVIOUS_MONTH_AMOUNT,

    ROUND(
        (MONTHLY_AMOUNT - PREVIOUS_MONTH_AMOUNT)
        / NULLIF(PREVIOUS_MONTH_AMOUNT, 0) * 100,
        2
    ) AS MOM_GROWTH_PERCENTAGE

FROM PREVIOUS_MONTH
ORDER BY YEAR_NUMBER, MONTH_NUMBER;


--Calculate a three-month moving average
--A moving average smooths fluctuations and helps identify broader trends.
--Business question: What is the average monthly transaction value over the latest three available months, including the current month?
WITH MONTHLY_TOTALS AS
(
    SELECT
        D.YEAR_NUMBER,
        D.MONTH_NUMBER,
        SUM(F.TRANSACTION_AMOUNT) AS MONTHLY_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_DATE D
        ON D.DATE_KEY = F.DATE_KEY
    GROUP BY
        D.YEAR_NUMBER,
        D.MONTH_NUMBER
)
SELECT
    YEAR_NUMBER,
    MONTH_NUMBER,

    ROUND(MONTHLY_AMOUNT, 2) AS MONTHLY_AMOUNT,

    ROUND(
        AVG(MONTHLY_AMOUNT) OVER
        (
            ORDER BY YEAR_NUMBER, MONTH_NUMBER
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS THREE_MONTH_MOVING_AVERAGE

FROM MONTHLY_TOTALS
ORDER BY YEAR_NUMBER, MONTH_NUMBER;


--Calculate customer transaction contribution
--how much each customer contributes to total transaction value.
--This query helps you understand how transaction value is distributed across customers.
--It can support a Pareto-style analysis: whether a relatively small group of customers accounts for a large share of transaction value.
WITH CUSTOMER_TOTALS AS
(
    SELECT
        C.CUSTOMER_ID,
        COUNT(*) AS TRANSACTION_COUNT,
        SUM(F.TRANSACTION_AMOUNT) AS CUSTOMER_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_CUSTOMER C
        ON C.CUSTOMER_KEY = F.CUSTOMER_KEY
    GROUP BY C.CUSTOMER_ID
),
CUSTOMER_CONTRIBUTION AS
(
    SELECT
        CUSTOMER_ID,
        TRANSACTION_COUNT,
        CUSTOMER_AMOUNT,

        SUM(CUSTOMER_AMOUNT) OVER
        (
            ORDER BY CUSTOMER_AMOUNT DESC
            ROWS BETWEEN UNBOUNDED PRECEDING
                     AND CURRENT ROW
        ) AS CUMULATIVE_AMOUNT,

        SUM(CUSTOMER_AMOUNT) OVER () AS OVERALL_AMOUNT

    FROM CUSTOMER_TOTALS
)
SELECT
    CUSTOMER_ID,
    TRANSACTION_COUNT,
    ROUND(CUSTOMER_AMOUNT, 2) AS CUSTOMER_AMOUNT,
    ROUND(CUMULATIVE_AMOUNT, 2) AS CUMULATIVE_AMOUNT,

    ROUND(
        CUMULATIVE_AMOUNT / NULLIF(OVERALL_AMOUNT, 0) * 100,
        2
    ) AS CUMULATIVE_CONTRIBUTION_PERCENTAGE

FROM CUSTOMER_CONTRIBUTION
ORDER BY CUSTOMER_AMOUNT DESC
FETCH FIRST 20 ROWS ONLY;


--Customer segmentation using NTILE()
--NTILE() divides rows into approximately equal-sized groups.
--We'll segment customers into four groups based on their total transaction value.
WITH CUSTOMER_TOTALS AS
(
    SELECT
        C.CUSTOMER_ID,
        COUNT(*) AS TRANSACTION_COUNT,
        SUM(F.TRANSACTION_AMOUNT) AS TOTAL_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS F
    JOIN DIM_CUSTOMER C
        ON C.CUSTOMER_KEY = F.CUSTOMER_KEY
    GROUP BY C.CUSTOMER_ID
),
CUSTOMER_SEGMENTS AS
(
    SELECT
        CUSTOMER_ID,
        TRANSACTION_COUNT,
        TOTAL_AMOUNT,

        NTILE(4) OVER
        (
            ORDER BY TOTAL_AMOUNT DESC
        ) AS CUSTOMER_QUARTILE

    FROM CUSTOMER_TOTALS
)
SELECT
    CUSTOMER_QUARTILE,

    CASE CUSTOMER_QUARTILE
        WHEN 1 THEN 'HIGH_VALUE'
        WHEN 2 THEN 'UPPER_MID_VALUE'
        WHEN 3 THEN 'LOWER_MID_VALUE'
        WHEN 4 THEN 'LOW_VALUE'
    END AS CUSTOMER_SEGMENT,

    COUNT(*) AS CUSTOMER_COUNT,

    ROUND(AVG(TOTAL_AMOUNT), 2) AS AVG_CUSTOMER_AMOUNT,

    ROUND(SUM(TOTAL_AMOUNT), 2) AS SEGMENT_TOTAL_AMOUNT

FROM CUSTOMER_SEGMENTS
GROUP BY CUSTOMER_QUARTILE
ORDER BY CUSTOMER_QUARTILE;


--Compare transaction status by channel using conditional aggregation
--Business question: Which channels have the most successful, failed, reversed and pending transactions?
--This is called conditional aggregation. It is frequently used in business reporting because it converts category values into separate analytical columns.
SELECT
    C.CHANNEL,

    COUNT(*) AS TOTAL_TRANSACTIONS,

    SUM(
        CASE WHEN S.TRANSACTION_STATUS = 'Success'
             THEN 1 ELSE 0 END
    ) AS SUCCESS_COUNT,

    SUM(
        CASE WHEN S.TRANSACTION_STATUS = 'Failed'
             THEN 1 ELSE 0 END
    ) AS FAILED_COUNT,

    SUM(
        CASE WHEN S.TRANSACTION_STATUS = 'Reversed'
             THEN 1 ELSE 0 END
    ) AS REVERSED_COUNT,

    SUM(
        CASE WHEN S.TRANSACTION_STATUS = 'Pending'
             THEN 1 ELSE 0 END
    ) AS PENDING_COUNT

FROM FACT_BANKING_TRANSACTIONS F

JOIN DIM_CHANNEL C
    ON C.CHANNEL_KEY = F.CHANNEL_KEY

JOIN DIM_TRANSACTION_STATUS S
    ON S.STATUS_KEY = F.STATUS_KEY

GROUP BY C.CHANNEL
ORDER BY TOTAL_TRANSACTIONS DESC;


--Rank states by transaction value and fraud-label percentage
--We'll combine aggregation, CTEs and ranking.
WITH STATE_ANALYSIS AS
(
    SELECT
        G.STATE,

        COUNT(*) AS TOTAL_TRANSACTIONS,

        SUM(F.TRANSACTION_AMOUNT) AS TOTAL_AMOUNT,

        SUM(
            CASE WHEN F.IS_FRAUD = 1
                 THEN 1 ELSE 0 END
        ) AS FRAUD_LABELLED_COUNT

    FROM FACT_BANKING_TRANSACTIONS F

    JOIN DIM_GEOGRAPHY G
        ON G.GEOGRAPHY_KEY = F.GEOGRAPHY_KEY

    GROUP BY G.STATE
)
SELECT
    STATE,
    TOTAL_TRANSACTIONS,
    ROUND(TOTAL_AMOUNT, 2) AS TOTAL_AMOUNT,
    FRAUD_LABELLED_COUNT,

    ROUND(
        FRAUD_LABELLED_COUNT * 100 /
        NULLIF(TOTAL_TRANSACTIONS, 0),
        2
    ) AS FRAUD_LABEL_PERCENTAGE,

    DENSE_RANK() OVER
    (
        ORDER BY TOTAL_AMOUNT DESC
    ) AS TRANSACTION_VALUE_RANK

FROM STATE_ANALYSIS
ORDER BY TRANSACTION_VALUE_RANK;


--Find each customer's most frequently used transaction type
--This is a useful example of ranking within groups using PARTITION BY.
--Understand PARTITION BY:
--
--Without PARTITION BY CUSTOMER_ID, Oracle would rank transaction types across all customers together.
--
--With it, the ranking starts again for every customer.
--
--If a customer has two transaction types tied for first place, this query returns one using the alphabetical tie-breaker. We can modify it to return all tied types using RANK().
WITH CUSTOMER_TRANSACTION_TYPES AS
(
    SELECT
        C.CUSTOMER_ID,
        T.TRANSACTION_TYPE,
        COUNT(*) AS TRANSACTION_COUNT
    FROM FACT_BANKING_TRANSACTIONS F

    JOIN DIM_CUSTOMER C
        ON C.CUSTOMER_KEY = F.CUSTOMER_KEY

    JOIN DIM_TRANSACTION_TYPE T
        ON T.TRANSACTION_TYPE_KEY = F.TRANSACTION_TYPE_KEY

    GROUP BY
        C.CUSTOMER_ID,
        T.TRANSACTION_TYPE
),
RANKED_TYPES AS
(
    SELECT
        CUSTOMER_ID,
        TRANSACTION_TYPE,
        TRANSACTION_COUNT,

        ROW_NUMBER() OVER
        (
            PARTITION BY CUSTOMER_ID
            ORDER BY TRANSACTION_COUNT DESC, TRANSACTION_TYPE
        ) AS TYPE_RANK

    FROM CUSTOMER_TRANSACTION_TYPES
)
SELECT
    CUSTOMER_ID,
    TRANSACTION_TYPE,
    TRANSACTION_COUNT
FROM RANKED_TYPES
WHERE TYPE_RANK = 1
ORDER BY CUSTOMER_ID;