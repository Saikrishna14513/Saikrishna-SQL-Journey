-- sample_data.sql
-- Sample data for the practice database (run schema.sql first).
-- The data is sized so that every query in queries/ returns rows:
-- two departments have more than 5 employees, salaries span all
-- CASE bands, one employee has no department (LEFT JOIN demo) and
-- one department has no employees (RIGHT JOIN demo).

INSERT INTO departments (id, department_name) VALUES
(1, 'Sales'),
(2, 'Engineering'),
(3, 'Human Resources'),
(4, 'Marketing'),
(5, 'Finance');

INSERT INTO employees (id, name, salary, hire_date, department_id) VALUES
-- Sales (6 employees)
(1,  'John Carter',   45000, '2021-03-15', 1),
(2,  'Mary Johnson',  52000, '2020-07-01', 1),
(3,  'Alex Brown',    61000, '2022-01-20', 1),
(4,  'Sara Lee',      48000, '2023-05-10', 1),
(5,  'David Kim',     75000, '2019-11-25', 1),
(6,  'Emma Wilson',   56000, '2022-09-14', 1),
-- Engineering (6 employees)
(7,  'James Miller',  95000, '2018-06-18', 2),
(8,  'Priya Nair',    88000, '2020-02-03', 2),
(9,  'Tom Becker',    72000, '2021-08-30', 2),
(10, 'Lisa Wong',     67000, '2022-04-12', 2),
(11, 'Raj Patel',    105000, '2017-10-05', 2),
(12, 'Anna Schmidt',  59000, '2023-02-27', 2),
-- Human Resources (3 employees)
(13, 'Karen White',   51000, '2021-12-01', 3),
(14, 'Paul Adams',    47000, '2022-06-21', 3),
(15, 'Nina Garcia',   63000, '2020-09-09', 3),
-- Marketing (2 employees)
(16, 'Chris Evans',   54000, '2023-01-16', 4),
(17, 'Julia Roberts', 46000, '2023-08-07', 4),
-- Not assigned to a department yet
(18, 'Sam Turner',    50000, '2024-01-08', NULL);

INSERT INTO sales (id, product_name, category, quantity, unit_price, sale_date, employee_id) VALUES
(1,  'Wireless Mouse',      'Accessories', 12,  25.50, '2025-01-06', 1),
(2,  'Laptop Stand',        'Accessories',  5,  49.99, '2025-01-13', 3),
(3,  'Mechanical Keyboard', 'Accessories',  8,  89.00, '2025-01-21', 2),
(4,  'USB-C Hub',           'Accessories', 15,  39.95, '2025-02-03', 5),
(5,  'Noise-Cancel Headphones', 'Audio',    6, 149.99, '2025-02-10', 1),
(6,  'Bluetooth Speaker',   'Audio',         9,  79.50, '2025-02-18', 6),
(7,  '27" Monitor',         'Displays',      4, 229.99, '2025-03-04', 3),
(8,  'Wireless Mouse',      'Accessories', 20,  25.50, '2025-03-11', 2),
(9,  'Webcam HD',           'Accessories',  11,  59.99, '2025-03-19', 5),
(10, 'Bluetooth Speaker',   'Audio',         7,  79.50, '2025-04-02', 6),
(11, 'Mechanical Keyboard', 'Accessories', 10,  89.00, '2025-04-09', 1),
(12, '27" Monitor',         'Displays',      3, 229.99, '2025-04-15', 16),
(13, 'USB-C Hub',           'Accessories', 13,  39.95, '2025-05-06', 3),
(14, 'Noise-Cancel Headphones', 'Audio',    5, 149.99, '2025-05-13', 2),
(15, 'Laptop Stand',        'Accessories',  8,  49.99, '2025-05-20', 17),
(16, 'Webcam HD',           'Accessories',  9,  59.99, '2025-06-03', 5),
(17, 'Wireless Mouse',      'Accessories', 16,  25.50, '2025-06-10', 6),
(18, 'Bluetooth Speaker',   'Audio',        12,  79.50, '2025-06-17', 16);
