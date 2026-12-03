# SQL Advanced Customer & Sales Insights

## Overview
A MySQL 8+ portfolio project that explores repeat customers, customer lifetime revenue, product rankings, monthly growth, running totals, moving averages, and query optimization using advanced SQL.

## Business Questions
- Who are the repeat and highest-value customers?
- Which products/categories drive completed-order revenue?
- How are customers ranked by spend and order frequency?
- How does revenue change month over month and quarter over quarter?
- What is cumulative revenue and the 3-month moving average?
- How can query plans and indexes be used thoughtfully?

## Database
`advanced_sales_insights` with Customers, Products, Orders, and Order_Items.

Sample data script generates 100 customers, 30 products, 300 orders, and 500 order-item rows. Orders include Completed, Pending, Cancelled, and Returned statuses. Revenue queries use Completed orders only.

## Setup (MySQL Workbench)
1. Open MySQL Workbench and connect to your local server.
2. Run `01_database_schema.sql`.
3. Run `02_sample_data.sql`.
4. Run the remaining SQL files in numerical order, or run one file at a time to study each topic.
5. Inspect results grids and compare the SQL comments with the outputs.

## Project Files
- `01_database_schema.sql` — create database, tables, constraints and baseline indexes.
- `02_sample_data.sql` — reproducible sample-data generation.
- `03_subqueries_ctes.sql` — subqueries, CTEs and city summaries.
- `04_repeat_customers.sql` — repeat customers, retention-style indicators, lifetime value.
- `05_customer_segmentation.sql` — revenue and frequency-based segments.
- `06_union_self_joins.sql` — UNION/UNION ALL and self-join examples.
- `07_window_functions.sql` — ROW_NUMBER, RANK, DENSE_RANK, NTILE.
- `08_lag_lead_growth.sql` — previous/next month and growth comparisons.
- `09_running_totals_moving_avg.sql` — cumulative metrics and rolling average.
- `10_product_customer_rankings.sql` — customer/product rankings and contribution.
- `11_query_optimization.sql` — EXPLAIN, EXPLAIN ANALYZE and index experiments.
- `business_insights.md` — interpretation guide and recommendations.

## SQL Concepts
Subqueries, CTEs, UNION, UNION ALL, self-joins, window functions, ranking, LAG, LEAD, cumulative sums, moving averages, conditional aggregation, indexing, and execution-plan analysis.

## Notes
- The sample data is deterministic but synthetic; it is not real customer data.
- Segmentation thresholds in `05_customer_segmentation.sql` are illustrative.
- Monthly queries only show months containing completed-order sales. A calendar table is needed for explicit zero-sales months.
- Revenue formula: `quantity * unit_price * (1 - discount)`.
- `EXPLAIN ANALYZE` is supported in MySQL 8.0.18+.
