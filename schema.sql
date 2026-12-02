-- schema.sql
-- Table definitions for the SQL Learning Journey practice database.
-- Run this file first, then sample_data.sql, then any query file.
--
-- Works with MySQL / PostgreSQL / SQLite (standard SQL types).

-- Departments: one row per department
CREATE TABLE departments (
    id              INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- Employees: one row per employee.
-- department_id references departments(id); it can be NULL for an
-- employee who has not been assigned to a department yet.
CREATE TABLE employees (
    id            INT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    salary        DECIMAL(10, 2) NOT NULL,
    hire_date     DATE NOT NULL,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments (id)
);

-- Sales: one row per sale, made by an employee.
-- revenue of a sale = quantity * unit_price
CREATE TABLE sales (
    id           INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50) NOT NULL,
    quantity     INT NOT NULL,
    unit_price   DECIMAL(10, 2) NOT NULL,
    sale_date    DATE NOT NULL,
    employee_id  INT NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees (id)
);
