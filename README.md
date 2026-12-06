# Telecom Customer Churn Analysis

![Dashboard](Dashboard.png)

## Problem
Which telecom customers are leaving, and how much monthly revenue is being lost because of it?

## Tools
- Python (pandas, matplotlib) for cleaning and exploration
- SQL (SQLite) for segment analysis
- Power BI for the dashboard

## Data
Telco Customer Churn dataset from Kaggle: 7,043 customers and 21 columns.

## Process
1. Cleaned the data in Python: converted `TotalCharges` from text to numbers, filled 11 blanks with 0 (new customers with tenure 0), and checked for duplicates.
2. Explored churn by contract, tenure, internet service and payment method.
3. Wrote SQL queries (GROUP BY, CTEs, window functions) to find the highest-risk customer groups and the revenue lost from them.
4. Built a Power BI dashboard with KPI cards, charts and slicers.

## Key findings
- Overall churn rate is 26.5%.
- Month-to-month contracts churn at 42.7%, against 2.8% for two-year contracts.
- Customers in their first 12 months churn at 47.4%.
- Electronic check users churn at 45.3%.
- Fiber optic customers churn at 41.9%, against 19.0% for DSL.
- Month-to-month fiber optic customers are about 30% of customers but account for about 72% of the monthly revenue lost to churn.

## Recommendations
- Offer a discount or benefit to move month-to-month customers to one-year plans.
- Improve onboarding and support during the first year.
- Investigate fiber optic pricing and service quality.
- Encourage automatic payment methods with a small reward.

## Limitations
This analysis shows associations, not proven causes. The data is a single snapshot, so any offers should be tested before rollout.

## Files
- `churn_analysis.ipynb`: Python cleaning and analysis
- `churn_queries.sql`: SQL queries
- `churn_analysis_PB.pbix`: Power BI dashboard
- `telco_clean.csv`: cleaned data
- `Dashboard.png` and `churn_by_*.png`: dashboard and chart images
