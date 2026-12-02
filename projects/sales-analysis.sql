-- projects/sales-analysis.sql
-- Mini project: business-style analysis queries on the practice database.
-- Load schema.sql and sample_data.sql first, then run these queries.

-- 1. Top 5 products by total revenue
SELECT product_name,
       SUM(quantity) AS units_sold,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 2. Monthly revenue trend
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
       COUNT(*) AS orders,
       SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sale_month;

-- 3. Revenue by product category
SELECT category,
       SUM(quantity) AS units_sold,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 4. Department salary ranking (average salary per department, ranked)
SELECT d.department_name,
       COUNT(e.id) AS employees,
       ROUND(AVG(e.salary), 2) AS avg_salary,
       RANK() OVER (ORDER BY AVG(e.salary) DESC) AS salary_rank
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
GROUP BY d.department_name
ORDER BY avg_salary DESC;

-- 5. Top salespeople by revenue generated
SELECT e.name AS employee,
       d.department_name,
       COUNT(s.id) AS sales_count,
       SUM(s.quantity * s.unit_price) AS total_revenue
FROM sales s
JOIN employees e ON s.employee_id = e.id
LEFT JOIN departments d ON e.department_id = d.id
GROUP BY e.name, d.department_name
ORDER BY total_revenue DESC;
