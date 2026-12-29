# Bank Customer Churn Analysis (SQL + Tableau)

An SQL analysis of 10,000 bank customers to find who is leaving the bank and why, using MySQL, with the findings presented in an interactive Tableau dashboard. The queries cover segmentation, CTEs and window functions, and the findings are turned into business recommendations.

## Interactive Dashboard
**[View the live Tableau dashboard](https://public.tableau.com/app/profile/nivedita.gorain/viz/BankCustomerChurnDashboard_17984628176990/BankCustomerChurnAnalysis10000customers20_4overallchurn)** (click a bar to filter the other charts)

![Dashboard](images/dashboard.png)

## Business Question
Which customers are most likely to leave the bank, and which segments should a retention team focus on first?

## Dataset
- **Source:** Bank customer churn dataset on Kaggle (`Churn_Modelling.csv`)
- **Size:** 10,000 customers, 14 columns
- **Target:** `Exited` (1 = customer left the bank)
- **Data quality:** 10,000 unique customer IDs, no duplicates and no missing values, so no cleaning was needed.

## Tools and SQL Skills
MySQL 8, MySQL Workbench, Tableau Public

- Aggregation: `GROUP BY`, `COUNT`, `SUM`, `AVG`, `ROUND`
- Conditional logic: `CASE WHEN` (age groups, member status, zero-balance flag)
- CTEs: comparing each country with the bank-wide average
- Window functions: `ROW_NUMBER() OVER (PARTITION BY ...)`, `SUM() OVER ()`, running totals and `NTILE`
- Dashboard: four linked charts with filter actions, cross-checked against the SQL results

## Key Findings

**Overall churn is 20.4%** (2,037 of 10,000 customers).

| Segment | Churn rate | Note |
|---|---|---|
| Germany | 32.4% | About double France (16.2%) and Spain (16.7%) |
| France | 16.2% | |
| Spain | 16.7% | |
| Female | 25.1% | |
| Male | 16.5% | |
| Age 18-29 | 7.6% | |
| Age 30-39 | 10.9% | |
| Age 40-49 | 30.8% | |
| **Age 50-59** | **56.0%** | Highest of any age group |
| Age 60+ | 27.9% | |
| 1 product | 27.7% | |
| **2 products** | **7.6%** | Lowest churn |
| 3 products | 82.7% | Only 266 customers |
| 4 products | 100% | Only 60 customers |
| Inactive members | 26.9% | |
| Active members | 14.3% | |
| Has a balance | 24.1% | 6,383 customers |
| Zero balance | 13.8% | 3,617 customers |

**What stands out**
1. **Germany holds 25% of customers but about 40% of all churners** (814 of 2,037). France has twice as many customers but a similar number of churners (810).
2. **Germany is still the outlier after a like-for-like check.** Germany has no zero-balance accounts, while about 48% of French and Spanish customers do, and customers with a balance churn more. Comparing only customers with a balance, Germany churns at 32.4% versus 19.6% for Spain and 18.2% for France. The balance mix explains part of the gap, but not all of it.
3. **Churn rises sharply with age.** Customers aged 40-59 make up roughly 6 in 10 of all churners (about 1,290 of 2,037, calculated from the age-group results).
4. **Churned customers are older and hold more money.** Average age is 44.8 for churned customers versus 37.4 for retained ones, and average balance is about 91,100 versus 72,700. Salary (about 101,500 vs 99,700) and credit score (645 vs 652) are close.
5. **Customers with a balance churn more.** They churn at 24.1% versus 13.8% for zero-balance customers, and make up about three quarters of all churners (about 1,537 of 2,037).
6. **Two products is the safest position.** Customers with 3 or 4 products churn at very high rates, but those groups are small (326 customers combined), so treat that result with caution.

## Recommendations
- **Investigate Germany** (customer feedback, pricing, competitor offers). Its churn stays well above France and Spain even when comparing only customers with a balance.
- Prioritise retention outreach for **inactive members**, customers **aged 40-59**, and **customers holding a balance**, since they account for most of the money leaving.
- Test **moving single-product customers to a second product**. Two-product customers churn far less, but this is an association, and an experiment is needed to confirm it works.
- Review why customers with 3 or 4 products leave so often, starting with a larger sample.

## Limitations
- This is a single snapshot and observational data, so the findings show associations, not causes.
- Several segments are small (3 and 4 products), so their rates are less reliable.
- The Germany comparison adjusts only for having a balance, not for every other difference between countries.
- There is no information on why customers left (complaints, fees, competitor offers).

## Project Structure
```
bank-customer-analytics/
├── data/       # Churn_Modelling.csv (download from Kaggle)
├── sql/        # analysis.sql: all queries
├── images/     # dashboard screenshot
└── README.md
```

## How to Run
1. Download `Churn_Modelling.csv` from Kaggle into `data/`.
2. In MySQL Workbench, create the `bank_analytics` database and a `customers` table with the 14 columns, then import the CSV (Table Data Import Wizard).
3. Run the queries in `sql/analysis.sql`.
4. For the dashboard, open the Tableau link above (no setup needed).

## Author
**Nivedita Gorain**
[LinkedIn](https://www.linkedin.com/in/nivedita-gorain) | [Tableau Public](https://public.tableau.com/app/profile/nivedita.gorain) | niveditagorain08@gmail.com
