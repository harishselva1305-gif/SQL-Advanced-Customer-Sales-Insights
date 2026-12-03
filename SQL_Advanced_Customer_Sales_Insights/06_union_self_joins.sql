USE advanced_sales_insights;

-- UNION removes duplicates; UNION ALL preserves all rows.
SELECT city FROM Customers WHERE city IN ('Chennai','Madurai')
UNION
SELECT city FROM Customers WHERE city IN ('Madurai','Coimbatore');

SELECT city FROM Customers WHERE city IN ('Chennai','Madurai')
UNION ALL
SELECT city FROM Customers WHERE city IN ('Madurai','Coimbatore');

-- Self-join: pairs of customers registered in the same city (avoid duplicate/reversed pairs).
SELECT a.customer_id,a.customer_name,b.customer_id other_customer_id,b.customer_name other_customer,
       a.city
FROM Customers a JOIN Customers b
  ON a.city=b.city AND a.customer_id<b.customer_id
ORDER BY a.city,a.customer_id,b.customer_id;

-- Self-join: customers who registered on the same date.
SELECT a.customer_id,a.customer_name,b.customer_id other_customer_id,b.customer_name other_customer,
       a.registration_date
FROM Customers a JOIN Customers b
  ON a.registration_date=b.registration_date AND a.customer_id<b.customer_id
ORDER BY a.registration_date;
