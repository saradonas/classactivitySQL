USE employee_reward; 

SELECT * FROM employee; 
SELECT first_name, last_name
FROM employee;
SELECT First_name AS Employee_Name
FROM employee;
SELECT LOWER(Last_name) AS Apellido 
FROM employee;

SELECT upper(last_name) AS Apellido 
FROM employee;
SELECT DISTINCT department
FROM employee;
SELECT SUBSTRING(first_name, 1, 4) AS first4
FROM employee; 
SELECT LOCATE('h', 'John') AS pos_h;
SELECT RTRIM(first_name) AS first_name_rtrim
FROM employee;
SELECT LTRIM(first_name) AS first_name_ltrim
FROM employee;
SELECT COUNT(*) AS clientes_con_a_en_nombre
FROM employee
WHERE First_name LIKE '%a%'
  AND Last_name NOT LIKE '%a%';
SELECT first_name, department
FROM employee, reward
WHERE date_reward < '2019-04-01';
SELECT department,
       ROUND(AVG(salary), 0) AS avg_salary
FROM employee
GROUP BY department
ORDER BY avg_salary DESC;
