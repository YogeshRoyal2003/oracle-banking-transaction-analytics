--ADVANCED BANKING ANALYSIS USING MORE COMPLEX QUERIES
--Customer value segmentation (RFM-style)
--RFM stands for:
-- Recency: How recently did the customer transact?
-- Frequency: How many transactions did the customer make?
-- Monetary: How much did the customer transact in total?
--We'll use the latest transaction date in your dataset as the reference date, rather than today's date. This makes the analysis appropriate for your historical dataset.
--What to understand: NTILE(4) divides customers into four groups. A recency score of 1 means more recent activity; frequency and monetary scores of 1 indicate higher transaction frequency and value.
-- 1. CUSTOMER VALUE SEGMENTATION

WITH customer_metrics AS
(
    SELECT
        c.CUSTOMER_ID,
        COUNT(f.TRANSACTION_ID) AS TRANSACTION_COUNT,
        SUM(f.TRANSACTION_AMOUNT) AS TOTAL_TRANSACTION_AMOUNT,
        MAX(d.FULL_DATE) AS LAST_TRANSACTION_DATE,
        TRUNC((SELECT MAX(FULL_DATE) FROM DIM_DATE))
            - TRUNC(MAX(d.FULL_DATE)) AS RECENCY_DAYS
    FROM FACT_BANKING_TRANSACTIONS f
    JOIN DIM_CUSTOMER c
        ON f.CUSTOMER_KEY = c.CUSTOMER_KEY
    JOIN DIM_DATE d
        ON f.DATE_KEY = d.DATE_KEY
    GROUP BY c.CUSTOMER_ID
),
customer_scores AS
(
    SELECT
        CUSTOMER_ID,
        TRANSACTION_COUNT,
        TOTAL_TRANSACTION_AMOUNT,
        LAST_TRANSACTION_DATE,
        RECENCY_DAYS,

        NTILE(4) OVER
            (ORDER BY RECENCY_DAYS ASC) AS RECENCY_SCORE,

        NTILE(4) OVER
            (ORDER BY TRANSACTION_COUNT DESC) AS FREQUENCY_SCORE,

        NTILE(4) OVER
            (ORDER BY TOTAL_TRANSACTION_AMOUNT DESC) AS MONETARY_SCORE
    FROM customer_metrics
)
SELECT
    CUSTOMER_ID,
    TRANSACTION_COUNT,
    ROUND(TOTAL_TRANSACTION_AMOUNT, 2) AS TOTAL_AMOUNT,
    LAST_TRANSACTION_DATE,
    RECENCY_DAYS,
    RECENCY_SCORE,
    FREQUENCY_SCORE,
    MONETARY_SCORE,
    CASE
        WHEN RECENCY_SCORE = 1
         AND FREQUENCY_SCORE = 1
         AND MONETARY_SCORE = 1
            THEN 'TOP CUSTOMERS'
        WHEN FREQUENCY_SCORE = 1
         AND MONETARY_SCORE IN (1, 2)
            THEN 'HIGH VALUE'
        WHEN RECENCY_SCORE IN (1, 2)
            THEN 'ACTIVE CUSTOMERS'
        WHEN RECENCY_SCORE = 4
            THEN 'INACTIVE CUSTOMERS'
        ELSE 'REGULAR CUSTOMERS'
    END AS CUSTOMER_SEGMENT
FROM customer_scores
ORDER BY TOTAL_AMOUNT DESC;


--Monthly active customers and new customers
--This helps answer two questions:
-- How many distinct customers transacted in each month?
-- How many of those customers were making their first recorded transaction in that month?
--"New customers" here means first observed in this dataset, not necessarily newly opened bank accounts.
-- 2. MONTHLY ACTIVE AND NEW CUSTOMERS

WITH monthly_customer_activity AS
(
    SELECT DISTINCT
        f.CUSTOMER_KEY,
        TRUNC(d.FULL_DATE, 'MM') AS MONTH_START
    FROM FACT_BANKING_TRANSACTIONS f
    JOIN DIM_DATE d
        ON f.DATE_KEY = d.DATE_KEY
),
first_customer_month AS
(
    SELECT
        CUSTOMER_KEY,
        MIN(MONTH_START) AS FIRST_TRANSACTION_MONTH
    FROM monthly_customer_activity
    GROUP BY CUSTOMER_KEY
)
SELECT
    m.MONTH_START,
    COUNT(DISTINCT m.CUSTOMER_KEY) AS MONTHLY_ACTIVE_CUSTOMERS,
    COUNT
    (
        DISTINCT CASE
            WHEN m.MONTH_START = fc.FIRST_TRANSACTION_MONTH
            THEN m.CUSTOMER_KEY
        END
    ) AS NEW_CUSTOMERS
FROM monthly_customer_activity m
JOIN first_customer_month fc
    ON m.CUSTOMER_KEY = fc.CUSTOMER_KEY
GROUP BY m.MONTH_START
ORDER BY m.MONTH_START;

--Identify the busiest transaction days and hours
--This identifies when transactions are most frequent.
-- 3. BUSIEST TRANSACTION DAYS AND HOURS

SELECT
    d.DAY_NAME,
    t.HOUR_VALUE,
    COUNT(f.TRANSACTION_ID) AS TRANSACTION_COUNT,
    ROUND(SUM(f.TRANSACTION_AMOUNT), 2) AS TOTAL_TRANSACTION_AMOUNT
FROM FACT_BANKING_TRANSACTIONS f
JOIN DIM_DATE d
    ON f.DATE_KEY = d.DATE_KEY
JOIN DIM_TIME t
    ON f.TIME_KEY = t.TIME_KEY
GROUP BY
    d.DAY_NAME,
    t.HOUR_VALUE
ORDER BY
    TRANSACTION_COUNT DESC
FETCH FIRST 20 ROWS ONLY;


--Transaction amount distribution
--We'll group transactions into understandable value bands.
-- 4. TRANSACTION AMOUNT DISTRIBUTION

SELECT
    CASE
        WHEN TRANSACTION_AMOUNT < 1000
            THEN 'BELOW 1,000'
        WHEN TRANSACTION_AMOUNT < 10000
            THEN '1,000 TO 9,999'
        WHEN TRANSACTION_AMOUNT < 50000
            THEN '10,000 TO 49,999'
        WHEN TRANSACTION_AMOUNT < 100000
            THEN '50,000 TO 99,999'
        WHEN TRANSACTION_AMOUNT < 500000
            THEN '100,000 TO 499,999'
        ELSE '500,000 AND ABOVE'
    END AS TRANSACTION_AMOUNT_BAND,

    COUNT(*) AS TRANSACTION_COUNT,
    ROUND(SUM(TRANSACTION_AMOUNT), 2) AS TOTAL_AMOUNT,
    ROUND(AVG(TRANSACTION_AMOUNT), 2) AS AVERAGE_AMOUNT

FROM FACT_BANKING_TRANSACTIONS
GROUP BY
    CASE
        WHEN TRANSACTION_AMOUNT < 1000
            THEN 'BELOW 1,000'
        WHEN TRANSACTION_AMOUNT < 10000
            THEN '1,000 TO 9,999'
        WHEN TRANSACTION_AMOUNT < 50000
            THEN '10,000 TO 49,999'
        WHEN TRANSACTION_AMOUNT < 100000
            THEN '50,000 TO 99,999'
        WHEN TRANSACTION_AMOUNT < 500000
            THEN '100,000 TO 499,999'
        ELSE '500,000 AND ABOVE'
    END
ORDER BY MIN(TRANSACTION_AMOUNT);

--Analyse transactions above the 99th percentile
-- 5. 99TH PERCENTILE HIGH-VALUE TRANSACTIONS

WITH percentile_limit AS
(
    SELECT
        PERCENTILE_CONT(0.99)
            WITHIN GROUP (ORDER BY TRANSACTION_AMOUNT)
            AS PERCENTILE_99
    FROM FACT_BANKING_TRANSACTIONS
)
SELECT
    p.PERCENTILE_99,
    COUNT(f.TRANSACTION_ID) AS HIGH_VALUE_TRANSACTION_COUNT,
    ROUND(SUM(f.TRANSACTION_AMOUNT), 2) AS HIGH_VALUE_TOTAL_AMOUNT,
    ROUND(AVG(f.TRANSACTION_AMOUNT), 2) AS HIGH_VALUE_AVERAGE_AMOUNT
FROM FACT_BANKING_TRANSACTIONS f
CROSS JOIN percentile_limit p
WHERE f.TRANSACTION_AMOUNT >= p.PERCENTILE_99
GROUP BY p.PERCENTILE_99;

--Fraud-labelled transactions by state and channel
--This investigates how the supplied fraud labels are distributed geographically and across channels.
--Important interpretation: This measures the distribution of records labelled as fraud in the source dataset. It does not establish that these transactions are confirmed fraudulent or that a particular channel or state causes fraud.
-- 6. FRAUD-LABEL DISTRIBUTION BY STATE AND CHANNEL

SELECT
    g.STATE,
    ch.CHANNEL,
    COUNT(f.TRANSACTION_ID) AS TOTAL_TRANSACTIONS,

    SUM
    (
        CASE
            WHEN f.IS_FRAUD = 1 THEN 1
            ELSE 0
        END
    ) AS FRAUD_LABELLED_TRANSACTIONS,

    ROUND
    (
        100 * SUM
        (
            CASE
                WHEN f.IS_FRAUD = 1 THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(f.TRANSACTION_ID), 0),
        2
    ) AS FRAUD_LABEL_PERCENTAGE

FROM FACT_BANKING_TRANSACTIONS f
JOIN DIM_GEOGRAPHY g
    ON f.GEOGRAPHY_KEY = g.GEOGRAPHY_KEY
JOIN DIM_CHANNEL ch
    ON f.CHANNEL_KEY = ch.CHANNEL_KEY
GROUP BY
    g.STATE,
    ch.CHANNEL
ORDER BY
    FRAUD_LABELLED_TRANSACTIONS DESC;
    
    
--Loan category transaction analysis
--This compares transaction activity across loan categories, including records with no loan and records where the loan type was missing.
-- 7. TRANSACTION ANALYSIS BY LOAN CATEGORY

SELECT
    l.HAS_LOAN,
    l.LOAN_TYPE,
    l.LOAN_TYPE_STATUS,

    COUNT(f.TRANSACTION_ID) AS TRANSACTION_COUNT,

    ROUND(SUM(f.TRANSACTION_AMOUNT), 2) AS TOTAL_TRANSACTION_AMOUNT,

    ROUND(AVG(f.TRANSACTION_AMOUNT), 2) AS AVERAGE_TRANSACTION_AMOUNT,

    ROUND(AVG(f.EMI_AMOUNT), 2) AS AVERAGE_EMI_AMOUNT

FROM FACT_BANKING_TRANSACTIONS f
JOIN DIM_LOAN l
    ON f.LOAN_KEY = l.LOAN_KEY
GROUP BY
    l.HAS_LOAN,
    l.LOAN_TYPE,
    l.LOAN_TYPE_STATUS
ORDER BY
    TRANSACTION_COUNT DESC;
    
    
--Customer transaction activity segments
--This groups customers based on how many transactions they made in the dataset.
-- 8. CUSTOMER ACTIVITY SEGMENTATION

WITH customer_activity AS
(
    SELECT
        CUSTOMER_KEY,
        COUNT(TRANSACTION_ID) AS TRANSACTION_COUNT,
        SUM(TRANSACTION_AMOUNT) AS TOTAL_AMOUNT
    FROM FACT_BANKING_TRANSACTIONS
    GROUP BY CUSTOMER_KEY
),
segmented_customers AS
(
    SELECT
        CUSTOMER_KEY,
        TRANSACTION_COUNT,
        TOTAL_AMOUNT,
        CASE
            WHEN TRANSACTION_COUNT >= 15 THEN 'VERY HIGH ACTIVITY'
            WHEN TRANSACTION_COUNT >= 10 THEN 'HIGH ACTIVITY'
            WHEN TRANSACTION_COUNT >= 5 THEN 'MEDIUM ACTIVITY'
            ELSE 'LOW ACTIVITY'
        END AS ACTIVITY_SEGMENT
    FROM customer_activity
)
SELECT
    ACTIVITY_SEGMENT,
    COUNT(*) AS CUSTOMER_COUNT,
    SUM(TRANSACTION_COUNT) AS TOTAL_TRANSACTIONS,
    ROUND(SUM(TOTAL_AMOUNT), 2) AS TOTAL_TRANSACTION_AMOUNT,
    ROUND(AVG(TRANSACTION_COUNT), 2) AS AVG_TRANSACTIONS_PER_CUSTOMER
FROM segmented_customers
GROUP BY ACTIVITY_SEGMENT
ORDER BY AVG(TRANSACTIONS_PER_CUSTOMER) DESC;