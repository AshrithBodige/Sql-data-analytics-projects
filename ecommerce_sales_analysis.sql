CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer VARCHAR(50),
  region VARCHAR(20),
  category VARCHAR(30),
  sales DECIMAL(10,2),
  profit DECIMAL(10,2)
);

INSERT INTO orders VALUES
(1,'Rahul','West','Technology',1200,300),
(2,'Priya','East','Furniture',800,120),
(3,'Amit','West','Technology',1500,450),
(4,'Sneha','Central','Office Supplies',400,80),
(5,'Kiran','South','Furniture',950,140),
(6,'Ananya','West','Furniture',1100,200),
(7,'Vikram','East','Technology',2000,600),
(8,'Divya','Central','Technology',1300,350),
(9,'Rohan','South','Office Supplies',300,60),
(10,'Meera','West','Office Supplies',500,110);

SELECT * FROM orders;
-- Q1 Total Sales and Profit
SELECT SUM(sales) AS total_sales, SUM(profit) AS total_profit, COUNT(*) AS total_orders
FROM orders;
-- Q2 Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
-- Q3 Sales by Category
SELECT category, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- Q4 Top 5 Customers
SELECT customer, sales, profit
FROM orders
ORDER BY sales DESC
LIMIT 5;