USE advanced_sales_insights;

-- Monthly revenue and month-over-month change. Calendar months without sales are not
-- represented in this sample query; a calendar table can be added for gap-free reporting.
WITH monthly AS (
 SELECT DATE_FORMAT(o.order_date,'%Y-%m-01') month_start,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
 WHERE o.order_status='Completed'
 GROUP BY DATE_FORMAT(o.order_date,'%Y-%m-01')
),
comparison AS (
 SELECT month_start,revenue,
        LAG(revenue) OVER (ORDER BY month_start) previous_month_revenue,
        LEAD(revenue) OVER (ORDER BY month_start) next_month_revenue
 FROM monthly
)
SELECT month_start,revenue,previous_month_revenue,next_month_revenue,
       revenue-previous_month_revenue revenue_change,
       ROUND(100*(revenue-previous_month_revenue)/NULLIF(previous_month_revenue,0),2) mom_growth_pct
FROM comparison ORDER BY month_start;

-- Revenue by quarter.
SELECT YEAR(order_date) sales_year,QUARTER(order_date) sales_quarter,
       SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
WHERE o.order_status='Completed'
GROUP BY YEAR(order_date),QUARTER(order_date)
ORDER BY sales_year,sales_quarter;
