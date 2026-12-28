CREATE TABLE customers (
 customer_id INT, name VARCHAR(50), city VARCHAR(50)
);
INSERT INTO customers VALUES
(1,'Arun','Hyderabad'),(2,'Priya','Bangalore'),
(3,'Rahul','Hyderabad'),(4,'Sneha','Chennai'),
(5,'Kiran','Bangalore'),(6,'Divya','Hyderabad');

CREATE TABLE transactions (
 txn_id INT, customer_id INT, amount INT, txn_type VARCHAR(20)
);
INSERT INTO transactions VALUES
(101,1,5000,'Credit'),(102,1,2000,'Debit'),
(103,2,10000,'Credit'),(104,3,3000,'Debit'),
(105,2,4000,'Debit'),(106,4,7000,'Credit'),
(107,1,1500,'Debit'),(108,5,12000,'Credit'),
(109,3,2500,'Credit'),(110,6,8000,'Credit'),
(111,4,3000,'Debit'),(112,5,5000,'Debit');

SELECT * FROM customers;
SELECT * FROM transactions;
-- Customer wise total transaction (JOIN)
SELECT c.name, c.city, COUNT(t.txn_id) AS total_txn,
SUM(t.amount) AS total_amount
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.name, c.city
ORDER BY total_amount DESC;

-- City wise total
SELECT c.city, SUM(t.amount) AS city_total
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.city ORDER BY city_total DESC;

-- Credit vs Debit
SELECT txn_type, COUNT(*) AS total_txn, SUM(amount) AS total_amount
FROM transactions GROUP BY txn_type;

-- Customer balance (Credit - Debit)
SELECT c.name,
SUM(CASE WHEN t.txn_type='Credit' THEN t.amount ELSE -t.amount END) AS balance
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.name ORDER BY balance DESC;