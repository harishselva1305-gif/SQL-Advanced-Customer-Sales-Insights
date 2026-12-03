# Business Insights — Interpretation Guide

Run the SQL files and use actual result sets to complete this report. Do not invent conclusions before running the queries.

## 1. Customer Insights
- Repeat customer share: use the output from `04_repeat_customers.sql`.
- Highest lifetime value: review customers sorted by lifetime revenue.
- Frequent customers: identify the highest completed order counts.
- At-risk/inactive customers: inspect latest completed-order dates; validate the 120-day rule for your analysis date.

## 2. Customer Segments
- High Value: revenue at or above ₹15,000 (illustrative threshold).
- Medium Value: ₹5,000–₹14,999.99.
- Low Value: below ₹5,000.
- Review whether thresholds fit the business and dataset; adjust if needed.

## 3. Product and Category Insights
- Top products: review category-level DENSE_RANK results.
- Category contribution: compare category revenue and percentages.
- Potential low performers: products with low revenue/units. Products with no completed sales should be investigated separately.

## 4. Sales Trend Insights
- Month-over-month: use `08_lag_lead_growth.sql` to find revenue changes and growth percentages.
- Running revenue: use `09_running_totals_moving_avg.sql`.
- Moving average: compare monthly revenue to the 3-month rolling average to identify smoothing/trend.

## 5. Recommendations to Management
Use data evidence to propose:
1. Retention campaigns for repeat/high-value customers.
2. Personalized offers for customers whose spend is declining.
3. Inventory planning around top-selling products/categories.
4. Bundles or promotions for weak product performers (after margin review).
5. Investigate month-over-month declines before allocating marketing budgets.
6. Review discount effectiveness and profitability—not just gross revenue.

## Report Template
- Analysis period:
- Total completed orders:
- Total revenue:
- Repeat-customer percentage:
- Top customer:
- Top product:
- Top category:
- Best revenue month:
- Worst revenue month:
- Month-over-month trend:
- Three evidence-backed recommendations:
