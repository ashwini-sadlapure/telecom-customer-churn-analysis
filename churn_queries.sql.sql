-- Telecom Customer Churn Analysis: SQL queries (SQLite)
-- Table: customers (7,043 rows, loaded from telco_clean.csv)
-- ChurnFlag: 1 = customer left, 0 = customer stayed

-- 1. Overall churn
SELECT COUNT(*) AS customers,
       SUM(ChurnFlag) AS churned,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers;

-- 2. Churn by contract type
SELECT Contract,
       COUNT(*) AS customers,
       SUM(ChurnFlag) AS churned,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;

-- 3. Churn by tenure group
SELECT CASE WHEN tenure <= 12 THEN '0-12'
            WHEN tenure <= 24 THEN '13-24'
            WHEN tenure <= 48 THEN '25-48'
            ELSE '49-72' END AS tenure_group,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- 4. Churn by internet service
SELECT InternetService,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;

-- 5. Churn by payment method
SELECT PaymentMethod,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- 6. Monthly revenue lost by contract and internet service
SELECT Contract,
       InternetService,
       COUNT(*) AS customers,
       SUM(ChurnFlag) AS churned,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate,
       ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges ELSE 0 END), 2)
           AS monthly_revenue_lost
FROM customers
GROUP BY Contract, InternetService
ORDER BY monthly_revenue_lost DESC;

-- 7. Share of customers, churners and lost revenue by group (CTE + window function)
WITH grp AS (
    SELECT Contract,
           InternetService,
           COUNT(*) AS customers,
           SUM(ChurnFlag) AS churned,
           SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges ELSE 0 END) AS lost_revenue
    FROM customers
    GROUP BY Contract, InternetService
)
SELECT Contract,
       InternetService,
       customers,
       churned,
       ROUND(100.0 * customers / SUM(customers) OVER (), 1) AS pct_of_customers,
       ROUND(100.0 * churned / SUM(churned) OVER (), 1) AS pct_of_churned,
       ROUND(lost_revenue, 2) AS lost_revenue,
       ROUND(100.0 * lost_revenue / SUM(lost_revenue) OVER (), 1) AS pct_of_lost_revenue
FROM grp
ORDER BY lost_revenue DESC;

-- 8. Does tech support relate to churn? (customers with internet only)
SELECT TechSupport,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
WHERE InternetService <> 'No'
GROUP BY TechSupport;

-- 9. Rank payment methods by churn risk within each contract (CTE + RANK)
WITH rates AS (
    SELECT Contract,
           PaymentMethod,
           COUNT(*) AS customers,
           ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
    FROM customers
    GROUP BY Contract, PaymentMethod
)
SELECT *,
       RANK() OVER (PARTITION BY Contract ORDER BY churn_rate DESC) AS risk_rank
FROM rates;

-- 10. Highest-risk segment: month-to-month, fiber optic, electronic check
SELECT COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_rate
FROM customers
WHERE Contract = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND PaymentMethod = 'Electronic check';