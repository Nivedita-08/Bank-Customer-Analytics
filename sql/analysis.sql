USE bank_analytics;

SELECT
    COUNT(*)                                   AS total_rows,
    COUNT(DISTINCT CustomerId)                 AS unique_customers,
    SUM(CASE WHEN CreditScore IS NULL OR Age IS NULL
              OR Balance IS NULL OR Geography IS NULL THEN 1 ELSE 0 END) AS rows_with_nulls
FROM customers;

SELECT
    COUNT(*)                                        AS customers,
    SUM(Exited)                                     AS churned,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers;

SELECT
    Geography,
    COUNT(*)                                        AS customers,
    SUM(Exited)                                     AS churned,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

SELECT
    Gender,
    COUNT(*)                                        AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers
GROUP BY Gender;

SELECT
    CASE
        WHEN Age < 30 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END                                             AS age_group,
    COUNT(*)                                        AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;


SELECT
    NumOfProducts,
    COUNT(*)                                        AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

SELECT
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS member_status,
    COUNT(*)                                        AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)        AS churn_rate_pct
FROM customers
GROUP BY member_status;


SELECT
    Geography,
    COUNT(*) AS customers,
    SUM(CASE WHEN Balance = 0 THEN 1 ELSE 0 END) AS zero_balance_customers,
    ROUND(100.0 * SUM(CASE WHEN Balance = 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS zero_balance_pct
FROM customers
GROUP BY Geography;


SELECT
    CASE WHEN Exited = 1 THEN 'Churned' ELSE 'Retained' END AS status,
    COUNT(*)                          AS customers,
    ROUND(AVG(Age), 1)                AS avg_age,
    ROUND(AVG(Balance), 0)            AS avg_balance,
    ROUND(AVG(EstimatedSalary), 0)    AS avg_salary,
    ROUND(AVG(CreditScore), 0)        AS avg_credit_score
FROM customers
GROUP BY status;

WITH country_churn AS (
    SELECT Geography,
           COUNT(*) AS customers,
           100.0 * SUM(Exited) / COUNT(*) AS churn_rate
    FROM customers
    GROUP BY Geography
),
overall AS (
    SELECT 100.0 * SUM(Exited) / COUNT(*) AS overall_rate FROM customers
)
SELECT c.Geography, c.customers,
       ROUND(c.churn_rate, 2)   AS churn_rate_pct,
       ROUND(o.overall_rate, 2) AS bank_avg_pct
FROM country_churn c
CROSS JOIN overall o
WHERE c.churn_rate > o.overall_rate;

SELECT *
FROM (
    SELECT CustomerId, Surname, Geography, Balance,
           ROW_NUMBER() OVER (PARTITION BY Geography ORDER BY Balance DESC) AS rn
    FROM customers
) ranked
WHERE rn <= 3
ORDER BY Geography, rn;

SELECT Geography,
       SUM(Exited) AS churned,
       ROUND(100.0 * SUM(Exited) / SUM(SUM(Exited)) OVER (), 2) AS pct_of_all_churn
FROM customers
GROUP BY Geography
ORDER BY pct_of_all_churn DESC;

SELECT
    Geography,
    ROUND(AVG(Balance), 0)               AS avg_balance,
    ROUND(AVG(Age), 1)                   AS avg_age,
    ROUND(AVG(NumOfProducts), 2)         AS avg_products,
    ROUND(100.0 * AVG(IsActiveMember), 1) AS active_pct
FROM customers
GROUP BY Geography;


SELECT Tenure,
       SUM(Exited) AS churned_in_year,
       SUM(SUM(Exited)) OVER (ORDER BY Tenure) AS cumulative_churned
FROM customers
GROUP BY Tenure
ORDER BY Tenure;


WITH q AS (
    SELECT Exited, NTILE(4) OVER (ORDER BY Balance) AS balance_quartile
    FROM customers
)
SELECT balance_quartile, COUNT(*) AS customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM q
GROUP BY balance_quartile
ORDER BY balance_quartile;

SELECT
    CASE WHEN Balance = 0 THEN 'Zero balance' ELSE 'Has balance' END AS balance_group,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY balance_group;


SELECT
    Geography,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
WHERE Balance > 0
GROUP BY Geography
ORDER BY churn_rate_pct DESC;

