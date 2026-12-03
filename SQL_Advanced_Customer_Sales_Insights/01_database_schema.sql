-- SQL Advanced Customer & Sales Insights
-- MySQL 8+
DROP DATABASE IF EXISTS advanced_sales_insights;
CREATE DATABASE advanced_sales_insights;
USE advanced_sales_insights;

CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  city VARCHAR(60) NOT NULL,
  registration_date DATE NOT NULL
);

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(120) NOT NULL,
  category VARCHAR(60) NOT NULL,
  price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  order_status ENUM('Completed','Pending','Cancelled','Returned') NOT NULL DEFAULT 'Completed',
  CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
  item_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
  discount DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (discount BETWEEN 0 AND 1),
  CONSTRAINT fk_items_order FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Useful indexes (additional optimization experiments are in 11_query_optimization.sql)
CREATE INDEX idx_orders_customer_date ON Orders(customer_id, order_date);
CREATE INDEX idx_orders_date_status ON Orders(order_date, order_status);
CREATE INDEX idx_items_order_product ON Order_Items(order_id, product_id);
CREATE INDEX idx_products_category ON Products(category);
