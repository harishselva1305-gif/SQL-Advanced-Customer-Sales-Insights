-- Deterministic generated sample data: 100 customers, 30 products,
-- 300 orders and 500 order items. Run after 01_database_schema.sql.
USE advanced_sales_insights;

INSERT INTO Customers(customer_id, customer_name, email, city, registration_date)
WITH RECURSIVE seq AS (
  SELECT 1 n UNION ALL SELECT n+1 FROM seq WHERE n < 100
)
SELECT n, CONCAT('Customer ', LPAD(n,3,'0')), CONCAT('customer',n,'@example.com'),
       ELT(1+(n%8),'Chennai','Madurai','Coimbatore','Bengaluru','Hyderabad','Mumbai','Pune','Delhi'),
       DATE_ADD('2023-01-01', INTERVAL ((n*13)%900) DAY)
FROM seq;

INSERT INTO Products(product_id, product_name, category, price)
WITH RECURSIVE seq AS (
  SELECT 1 n UNION ALL SELECT n+1 FROM seq WHERE n < 30
)
SELECT n, CONCAT(ELT(1+(n%6),'Laptop','Phone','Headphones','Keyboard','Monitor','Mouse'),' Model ',n),
       ELT(1+(n%5),'Electronics','Accessories','Office','Gaming','Home'),
       ROUND(250 + (n*137)%4750,2)
FROM seq;

INSERT INTO Orders(order_id, customer_id, order_date, order_status)
WITH RECURSIVE seq AS (
  SELECT 1 n UNION ALL SELECT n+1 FROM seq WHERE n < 300
)
SELECT n, 1+((n*17)%100),
       DATE_ADD('2024-01-01', INTERVAL ((n*19)%730) DAY),
       CASE WHEN n%17=0 THEN 'Cancelled'
            WHEN n%23=0 THEN 'Returned'
            WHEN n%11=0 THEN 'Pending' ELSE 'Completed' END
FROM seq;

-- 500 items: 2 lines for orders 1..200, then one line for orders 201..300.
INSERT INTO Order_Items(item_id, order_id, product_id, quantity, unit_price, discount)
WITH RECURSIVE seq AS (
  SELECT 1 n UNION ALL SELECT n+1 FROM seq WHERE n < 500
)
SELECT n,
       CASE WHEN n <= 400 THEN 1 + FLOOR((n-1)/2) ELSE 201 + (n-401) END,
       1+((n*7)%30),
       1+(n%5),
       p.price,
       CASE WHEN n%10=0 THEN 0.10 WHEN n%7=0 THEN 0.05 ELSE 0 END
FROM seq
JOIN Products p ON p.product_id = 1+((seq.n*7)%30);
