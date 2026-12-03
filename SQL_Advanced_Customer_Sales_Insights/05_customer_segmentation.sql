USE advanced_sales_insights;

-- Segment customers by completed-order revenue (thresholds are illustrative; adjust to business needs).
WITH spend AS (
  SELECT c.customer_id,c.customer_name,c.city,
         COALESCE(SUM(oi.quantity*oi.unit_price*(1-oi.discount)),0) total_spend,
         COUNT(DISTINCT o.order_id) completed_orders
  FROM Customers c LEFT JOIN Orders o
    ON o.customer_id=c.customer_id AND o.order_status='Completed'
  LEFT JOIN Order_Items oi ON oi.order_id=o.order_id
  GROUP BY c.customer_id,c.customer_name,c.city
)
SELECT *,
       CASE WHEN total_spend >= 15000 THEN 'High Value'
            WHEN total_spend >= 5000 THEN 'Medium Value'
            ELSE 'Low Value' END customer_segment
FROM spend ORDER BY total_spend DESC;

-- Frequency-based segment example.
WITH frequency AS (
 SELECT c.customer_id,c.customer_name,COUNT(o.order_id) completed_orders
 FROM Customers c LEFT JOIN Orders o
   ON o.customer_id=c.customer_id AND o.order_status='Completed'
 GROUP BY c.customer_id,c.customer_name
)
SELECT *,
 CASE WHEN completed_orders >= 5 THEN 'Frequent'
      WHEN completed_orders >= 2 THEN 'Repeat'
      WHEN completed_orders = 1 THEN 'One-time'
      ELSE 'No completed orders' END frequency_segment
FROM frequency ORDER BY completed_orders DESC;
