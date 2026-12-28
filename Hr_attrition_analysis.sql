CREATE TABLE employees (
 id INT, name VARCHAR(50), department VARCHAR(50),
 salary INT, experience INT, attrition VARCHAR(10)
);

INSERT INTO employees VALUES
(1,'Arun','Sales',30000,1,'Yes'),
(2,'Priya','IT',80000,5,'No'),
(3,'Rahul','Sales',32000,2,'Yes'),
(4,'Sneha','HR',50000,4,'No'),
(5,'Kiran','IT',85000,6,'No'),
(6,'Divya','Sales',28000,1,'Yes'),
(7,'Manoj','IT',60000,3,'Yes'),
(8,'Anitha','HR',52000,5,'No'),
(9,'Vijay','Sales',35000,2,'No'),
(10,'Kavya','IT',90000,7,'No'),
(11,'Ravi','HR',45000,2,'Yes'),
(12,'Meena','Sales',31000,1,'Yes'),
(13,'Arjun','IT',75000,4,'No'),
(14,'Pooja','HR',55000,6,'No'),
(15,'Nikhil','Sales',33000,3,'Yes');

SELECT * FROM employees;
-- Attrition count
SELECT attrition, COUNT(*) AS total
FROM employees GROUP BY attrition;

-- Attrition rate %
SELECT ROUND(SUM(attrition='Yes')*100.0/COUNT(*),2) AS attrition_rate
FROM employees;

-- Department wise attrition
SELECT department, COUNT(*) AS total,
SUM(attrition='Yes') AS left_employees
FROM employees GROUP BY department;

-- Avg salary by attrition
SELECT attrition, ROUND(AVG(salary),0) AS avg_salary,
ROUND(AVG(experience),1) AS avg_exp
FROM employees GROUP BY attrition;
-- High risk employees
SELECT name, department, salary, experience,
CASE WHEN salary < 35000 THEN 'High Risk'
WHEN salary < 60000 THEN 'Medium Risk'
ELSE 'Low Risk' END AS risk_level
FROM employees ORDER BY salary;

-- Salary rank in department
SELECT name, department, salary,
RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees;