# Retail Sales & Customer Churn Analysis

Analysis of the UCI Online Retail II dataset (UK online retailer, Dec 2009 to Dec 2011) using PostgreSQL and Power BI.



![Dashboard](dashboard.png)



## Data cleaning
- Started with 1,067,371 rows; removed duplicates, missing customer IDs, cancellations and invalid quantities or prices, leaving 779,425 rows (5,878 customers).
- Removed two bulk orders that were cancelled straight away, which were inflating revenue.

## Key findings
1. Sales peak from September to November every year, about 36% of total revenue.
2. 50.9% of customers (no purchase in the last 90 days) have churned, but they account for only 19.3% of revenue.
3. Active customers averaged 9.6 orders versus 3.1 for churned ones.
4. The UK generates about 82.6% of revenue.

## Recommendations
- Offer incentives for a second and third order to build repeat buying.
- Run win-back campaigns for high-value churned customers before the September peak.

## Limitations
- Churn uses a 90-day assumption.
- December 2011 is a partial month.
- Smaller cancellations may remain in the data.

## Tools
PostgreSQL, SQL (window functions, views, aggregations), Power BI, DAX, Python (pandas)
