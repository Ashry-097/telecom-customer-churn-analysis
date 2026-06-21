# Telecom Customer Churn Analysis | SQL + Power BI

A complete analysis of customer churn for a telecom company, using **PostgreSQL** for data cleaning and analysis, and **Power BI** for building an interactive dashboard to support decision-making.

## Project Overview

- **Dataset size:** 7,043 customers × 21 features
- **Overall churn rate:** 26.54%
- **Key finding:** Month-to-month customers churn at 42.71%, compared to just 2.83% for two-year contracts

## Tools Used

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage, cleaning, and analysis using SQL |
| Power BI Desktop | Interactive dashboard connected directly to the database + DAX measures |

## Project Structure

```
telco_churn_project/
├── 01_create_table.sql
├── 02_data_quality_checks.sql
├── 03_overall_churn_rate.sql
├── 04_churn_rate_by_contract.sql
├── 05_churn_by_tenure_group.sql
├── 06_top5_charges_by_contract.sql
├── 07_running_total_churned.sql
├── 08_above_avg_paying_churned.sql
├── 09_highest_churn_rate_by_payment.sql
├── Telecom_Customers_Churn.pbix
└── README.md
```

## Key Insights

### Churn by Contract Type
| Contract Type | Churn Rate |
|---|---|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.83% |

### Risk Segmentation
| Segment | Churn Rate | Description |
|---|---|---|
| High Risk | 60.37% | Month-to-month + Fiber optic internet + Electronic check payment |
| Medium Risk | 33.72% | Month-to-month contract only |
| Low Risk | 6.76% | All other combinations |

### Financial Impact
- **Monthly revenue at risk:** 139.13K (30.5% of total monthly revenue of 456.12K)
- **Annual revenue at risk:** 1.67M
- **Average Customer Lifetime Value (CLTV):** Churned customers 1.53K vs. Active customers 2.55K — churned customers are generally newer and haven't built up significant lifetime value yet

### Tenure Impact (Customer Lifetime)
| Tenure Group | Churn Rate |
|---|---|
| 0-12 months | 47.44% |
| 13-24 months | 28.71% |
| 25-48 months | 20.39% |
| 49+ months | 9.51% |

**Note (Outlier):** Two individual customers were observed to churn after 69 months of tenure (~5.75 years). Given the very small sample size (2 out of 7,043), this is an isolated edge case rather than a general trend. The core pattern — churn risk decreasing sharply with tenure — remains strong and consistent.

## SQL Skills Demonstrated
- `CASE WHEN` for classification and segmentation
- `CTE (WITH)` for organizing multi-step queries
- Window Functions: `RANK()`, `DENSE_RANK()`, `SUM() OVER` (running totals)
- Correlated Subqueries for dynamic per-group comparisons
- `ALTER TABLE ... USING` for data type conversion
- `UPDATE` with precise conditions for data cleaning

## Power BI / DAX Skills Demonstrated
- Connecting Power BI directly to a PostgreSQL database
- DAX Measures: `CALCULATE`, `DIVIDE`, `SUM`, `AVERAGE`, `COUNTROWS`
- DAX Calculated Columns: `SWITCH(TRUE(), ...)` for customer classification (Risk Segment, Tenure Group)
- Designed 4 interactive pages: Overview, Churn Drivers, Risk Segmentation, Financial Impact
- Used multiple visual types: KPI Cards, Donut, Bar, Line, Gauge, Matrix

## How to Run
1. Create a new PostgreSQL database
2. Run the SQL files in order, from 01 to 09
3. Open `Telecom_Customers_Churn.pbix` in Power BI Desktop, or reconnect to the database via Get Data → PostgreSQL

## Future Improvements
- Build a predictive model (Logistic Regression / Random Forest) in Python to estimate individual churn probability
- Explore an alternative "Engagement Score" (based on number of subscribed services) as an additional risk factor
- Investigate the cause of long-tenure churn (60+ months) using complaint or satisfaction survey data, which isn't currently available in this dataset

---
**Data source:** IBM Telco Customer Churn Dataset -- https://www.kaggle.com/datasets/blastchar/telco-customer-churn

