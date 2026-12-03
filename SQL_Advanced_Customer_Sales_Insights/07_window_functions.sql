USE advanced_sales_insights;

-- Customer revenue ranks: ROW_NUMBER gives unique positions; RANK leaves gaps after ties;
-- DENSE_RANK leaves no gaps after ties.
WITH customer_revenue AS (
 SELECT c.customer_id,c.customer_name,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id
 JOIN Order_Items oi ON oi.order_id=o.order_id
 WHERE o.order_status='Completed'
 GROUP BY c.customer_id,c.customer_name
)
SELECT customer_id,customer_name,revenue,
       ROW_NUMBER() OVER (ORDER BY revenue DESC) row_num,
       RANK() OVER (ORDER BY revenue DESC) revenue_rank,
       DENSE_RANK() OVER (ORDER BY revenue DESC) dense_rank
FROM customer_revenue ORDER BY revenue DESC;

-- Product ranks within each category; top 3 products per category.
WITH product_revenue AS (
 SELECT p.product_id,p.product_name,p.category,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Products p JOIN Order_Items oi ON oi.product_id=p.product_id
 JOIN Orders o ON o.order_id=oi.order_id
 WHERE o.order_status='Completed'
 GROUP BY p.product_id,p.product_name,p.category
),
ranked AS (
 SELECT *,DENSE_RANK() OVER (PARTITION BY category ORDER BY revenue DESC) category_rank
 FROM product_revenue
)
SELECT * FROM ranked WHERE category_rank<=3 ORDER BY category,category_rank;

-- NTILE: divide customers into four revenue quartiles.
WITH spending AS (
 SELECT c.customer_id,c.customer_name,
        COALESCE(SUM(oi.quantity*oi.unit_price*(1-oi.discount)),0) revenue
 FROM Customers c LEFT JOIN Orders o
  ON o.customer_id=c.customer_id AND o.order_status='Completed'
 LEFT JOIN Order_Items oi ON oi.order_id=o.order_id
 GROUP BY c.customer_id,c.customer_name
)
SELECT *,NTILE(4) OVER (ORDER BY revenue DESC) revenue_quartile
FROM spending ORDER BY revenue DESC;
