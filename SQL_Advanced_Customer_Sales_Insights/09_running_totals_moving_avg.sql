USE advanced_sales_insights;

-- Cumulative revenue and three-month moving average.
WITH monthly AS (
 SELECT STR_TO_DATE(DATE_FORMAT(o.order_date,'%Y-%m-01'),'%Y-%m-%d') month_start,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
 WHERE o.order_status='Completed'
 GROUP BY month_start
)
SELECT month_start,revenue,
       SUM(revenue) OVER (ORDER BY month_start
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) running_revenue,
       AVG(revenue) OVER (ORDER BY month_start
         ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) moving_avg_3_month
FROM monthly ORDER BY month_start;

-- Cumulative completed-order counts by date.
WITH daily_orders AS (
 SELECT order_date,COUNT(*) orders_count FROM Orders
 WHERE order_status='Completed' GROUP BY order_date
)
SELECT order_date,orders_count,
       SUM(orders_count) OVER (ORDER BY order_date
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) cumulative_orders
FROM daily_orders ORDER BY order_date;
