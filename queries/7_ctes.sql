-- 7_ctes.sql
-- Common Table Expressions (CTEs): a temporary, named result set defined
-- with WITH ... AS (...) that the main query can read like a table.
-- CTEs make complex queries easier to read step by step.

-- Example 1: Employees earning more than their own department's average.
-- Step 1 (CTE): compute the average salary per department.
-- Step 2: join employees back to that average and filter.
WITH dept_avg AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.name, e.salary, d.department_name, da.avg_salary AS dept_avg_salary
FROM employees e
JOIN dept_avg da ON e.department_id = da.department_id
JOIN departments d ON e.department_id = d.id
WHERE e.salary > da.avg_salary
ORDER BY e.salary DESC;

-- Example 2: Monthly revenue with a running total.
-- Step 1 (CTE): total revenue per month from the sales table.
-- Step 2: add a running total with a window function over the months.
WITH monthly_revenue AS (
    SELECT DATE_FORMAT(sale_date, '%Y-%m') AS sale_month,
           SUM(quantity * unit_price) AS revenue
    FROM sales
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)
SELECT sale_month,
       revenue,
       SUM(revenue) OVER (ORDER BY sale_month) AS running_total
FROM monthly_revenue
ORDER BY sale_month;

-- Example 3: Top 3 products by revenue.
-- Step 1 (CTE): revenue per product, ranked with RANK().
-- Step 2: keep only the top 3 ranks.
WITH product_revenue AS (
    SELECT product_name,
           SUM(quantity * unit_price) AS revenue,
           RANK() OVER (ORDER BY SUM(quantity * unit_price) DESC) AS revenue_rank
    FROM sales
    GROUP BY product_name
)
SELECT product_name, revenue, revenue_rank
FROM product_revenue
WHERE revenue_rank <= 3
ORDER BY revenue_rank;
