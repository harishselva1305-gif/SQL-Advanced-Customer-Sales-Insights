USE advanced_sales_insights;

-- 1) Run EXPLAIN before executing the query to inspect plan estimates.
EXPLAIN
SELECT o.customer_id,SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
WHERE o.order_status='Completed' AND o.order_date>='2025-01-01'
GROUP BY o.customer_id;

-- 2) EXPLAIN ANALYZE executes the query and reports actual timing/rows (MySQL 8.0.18+).
EXPLAIN ANALYZE
SELECT o.customer_id,SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
FROM Orders o JOIN Order_Items oi ON oi.order_id=o.order_id
WHERE o.order_status='Completed' AND o.order_date>='2025-01-01'
GROUP BY o.customer_id;

-- 3) Index concepts: indexes already created in the schema for join/filter columns.
-- Example additional index; evaluate with EXPLAIN before/after and keep only if useful.
-- CREATE INDEX idx_orders_status_date_customer ON Orders(order_status,order_date,customer_id);
-- DROP INDEX idx_orders_status_date_customer ON Orders;

-- 4) More readable query using explicit columns and pre-aggregation.
WITH customer_revenue AS (
 SELECT o.customer_id,
        SUM(oi.quantity*oi.unit_price*(1-oi.discount)) revenue
 FROM Orders o
 JOIN Order_Items oi ON oi.order_id=o.order_id
 WHERE o.order_status='Completed'
 GROUP BY o.customer_id
)
SELECT customer_id,revenue FROM customer_revenue ORDER BY revenue DESC;

-- Performance notes:
-- * Indexes can improve selective filtering and joins but add storage/write overhead.
-- * Avoid wrapping indexed filter columns in functions where possible.
-- * Use EXPLAIN to check estimated rows, chosen keys, join order, and access type.
-- * Compare timings on larger data; this small sample may not demonstrate big speed gains.
-- * Don't add indexes blindly; measure first.
