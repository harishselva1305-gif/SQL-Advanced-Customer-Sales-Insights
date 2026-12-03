USE advanced_sales_insights;

-- Top 10 customers by lifetime completed-order revenue.
WITH revenue AS (
 SELECT c.customer_id,c.customer_name,c.city,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) lifetime_revenue,
        COUNT(DISTINCT o.order_id) completed_orders
 FROM Customers c JOIN Orders o ON o.customer_id=c.customer_id
 JOIN Order_Items oi ON oi.order_id=o.order_id
 WHERE o.order_status='Completed'
 GROUP BY c.customer_id,c.customer_name,c.city
)
SELECT *,RANK() OVER (ORDER BY lifetime_revenue DESC) revenue_rank
FROM revenue ORDER BY lifetime_revenue DESC LIMIT 10;

-- Product performance: revenue, units, orders, category contribution.
WITH product_sales AS (
 SELECT p.product_id,p.product_name,p.category,
        SUM(oi.quantity) units_sold,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue,
        COUNT(DISTINCT o.order_id) order_count
 FROM Products p JOIN Order_Items oi ON oi.product_id=p.product_id
 JOIN Orders o ON o.order_id=oi.order_id
 WHERE o.order_status='Completed'
 GROUP BY p.product_id,p.product_name,p.category
),
category_totals AS (
 SELECT category,SUM(revenue) category_revenue FROM product_sales GROUP BY category
)
SELECT ps.*,ROUND(100*ps.revenue/NULLIF(ct.category_revenue,0),2) category_share_pct
FROM product_sales ps JOIN category_totals ct USING(category)
ORDER BY ps.revenue DESC;

-- Category revenue contribution to overall revenue.
WITH category_revenue AS (
 SELECT p.category,SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Products p JOIN Order_Items oi ON oi.product_id=p.product_id
 JOIN Orders o ON o.order_id=oi.order_id
 WHERE o.order_status='Completed'
 GROUP BY p.category
)
SELECT category,revenue,ROUND(100*revenue/SUM(revenue) OVER(),2) overall_share_pct
FROM category_revenue ORDER BY revenue DESC;
