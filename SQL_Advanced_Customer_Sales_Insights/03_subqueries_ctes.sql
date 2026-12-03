USE advanced_sales_insights;

-- Q1: Customers whose order count exceeds the average order count per customer.
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) order_count
FROM Customers c LEFT JOIN Orders o ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id) > (
  SELECT AVG(order_count) FROM (
    SELECT customer_id, COUNT(*) order_count FROM Orders GROUP BY customer_id
  ) x
)
ORDER BY order_count DESC;

-- Q2: Products priced above their category average.
SELECT p.product_id,p.product_name,p.category,p.price
FROM Products p
WHERE p.price > (SELECT AVG(p2.price) FROM Products p2 WHERE p2.category=p.category)
ORDER BY p.category,p.price DESC;

-- Q3: Customers whose completed-order spending is above the average customer spend.
WITH customer_spend AS (
  SELECT o.customer_id, SUM(oi.quantity*oi.unit_price*(1-oi.discount)) spend
  FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
  WHERE o.order_status='Completed'
  GROUP BY o.customer_id
)
SELECT c.customer_id,c.customer_name,cs.spend
FROM customer_spend cs JOIN Customers c ON c.customer_id=cs.customer_id
WHERE cs.spend > (SELECT AVG(spend) FROM customer_spend)
ORDER BY cs.spend DESC;

-- Q4: Products never ordered (NOT EXISTS avoids NULL pitfalls of NOT IN).
SELECT p.product_id,p.product_name,p.category
FROM Products p
WHERE NOT EXISTS (SELECT 1 FROM Order_Items oi WHERE oi.product_id=p.product_id);

-- Q5: CTEs to create monthly revenue and customer spend summaries.
WITH completed_sales AS (
  SELECT o.order_id,o.customer_id,o.order_date,
         oi.quantity*oi.unit_price*(1-oi.discount) line_revenue
  FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
  WHERE o.order_status='Completed'
),
monthly_revenue AS (
  SELECT DATE_FORMAT(order_date,'%Y-%m') month,
         SUM(line_revenue) revenue,
         COUNT(DISTINCT order_id) orders_count
  FROM completed_sales GROUP BY DATE_FORMAT(order_date,'%Y-%m')
)
SELECT * FROM monthly_revenue ORDER BY month;

-- Q6: Example of a multi-CTE query: top customer spend by city.
WITH spend AS (
  SELECT o.customer_id,SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
  FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
  WHERE o.order_status='Completed' GROUP BY o.customer_id
),
customer_city AS (
  SELECT c.customer_id,c.customer_name,c.city,COALESCE(s.revenue,0) revenue
  FROM Customers c LEFT JOIN spend s ON s.customer_id=c.customer_id
)
SELECT city,COUNT(*) customers,ROUND(AVG(revenue),2) avg_revenue,
       MAX(revenue) highest_customer_revenue
FROM customer_city GROUP BY city ORDER BY avg_revenue DESC;
