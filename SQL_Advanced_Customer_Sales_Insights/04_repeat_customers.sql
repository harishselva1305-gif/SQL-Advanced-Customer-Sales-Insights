USE advanced_sales_insights;

-- Repeat customers: customers with at least two completed orders.
WITH customer_orders AS (
  SELECT customer_id,COUNT(*) order_count,MIN(order_date) first_order,MAX(order_date) last_order
  FROM Orders WHERE order_status='Completed' GROUP BY customer_id
)
SELECT c.customer_id,c.customer_name,c.city,co.order_count,co.first_order,co.last_order
FROM customer_orders co JOIN Customers c ON c.customer_id=co.customer_id
WHERE co.order_count >= 2 ORDER BY co.order_count DESC, c.customer_name;

-- Repeat-customer percentage (of customers who have completed at least one order).
WITH order_counts AS (
  SELECT customer_id,COUNT(*) order_count FROM Orders
  WHERE order_status='Completed' GROUP BY customer_id
)
SELECT ROUND(100.0*SUM(order_count>=2)/COUNT(*),2) repeat_customer_pct
FROM order_counts;

-- Customer lifetime revenue and average order value.
SELECT c.customer_id,c.customer_name,
       COUNT(DISTINCT o.order_id) completed_orders,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount)),2) lifetime_revenue,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount))/COUNT(DISTINCT o.order_id),2) avg_order_value
FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id
JOIN Order_Items oi ON oi.order_id=o.order_id
WHERE o.order_status='Completed'
GROUP BY c.customer_id,c.customer_name
ORDER BY lifetime_revenue DESC;

-- Customers whose most recent completed order is more than 120 days ago.
SELECT c.customer_id,c.customer_name,MAX(o.order_date) last_completed_order
FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id
WHERE o.order_status='Completed'
GROUP BY c.customer_id,c.customer_name
HAVING last_completed_order < DATE_SUB(CURDATE(),INTERVAL 120 DAY)
ORDER BY last_completed_order;
