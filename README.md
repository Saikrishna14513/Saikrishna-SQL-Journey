# Saikrishna-SQL-Journey

**My SQL Learning Journey**

This repository documents my journey of learning SQL for Data Analyst roles.
It includes key concepts, definitions, and practical queries that all run against a small practice database (see **How to Run** below).

**SQL Definition:**

SQL Stands for Structured Query Language. SQL is a programming language used to communicate with databases. By using SQL queries, we can store, process, analyze, and manipulate databases.

**Topics Covered**
### 1. Basic Queries**

- **SELECT**: Select is used to retrieve data from the table.
- **WHERE**: Where is used to filter records based on conditions
- **ORDER BY**: Order by is used to sort the results of a returned query based on an ascending or Descending order.
- **LIMIT**: Limit is used to restrict the number of rows of a returned query.


### 2. Joins
Joins are used to combine data from multiple tables.

- **INNER JOIN**: Returns only the rows that have matching values in both tables.
- **LEFT JOIN**: Returns all records from the left table and matching records from  the right table.
- **RIGHT JOIN**: Returns all records from the right table and matching records from the left table.
- **FULL JOIN**: Returns all records from both tables.


### 3. Aggregations
Aggregation functions perform calculations on multiple rows.

- **COUNT()**: Counts rows
- **SUM()**: Calculates total
- **AVG()**: Finds average
- **MAX() / MIN()**: Finds highest/lowest value
- **GROUP BY**: Groups rows for aggregation


### 4. Subqueries
A subquery is a query inside another query.

- Used for filtering, calculations, and comparisons
- Can be used in SELECT, WHERE, or FROM


### 5. Window Functions
Window functions perform calculations across a set of rows without grouping rows.

- **RANK()**: Assigns rank to rows
- **ROW_NUMBER()**: Assigns unique row numbers
- **PARTITION BY**: Divides data into groups

---

### 6. CASE Statements
Used for conditional logic in SQL (like IF-ELSE).

- Helps categorize or transform data


### 7. CTEs (Common Table Expressions)
A CTE is a temporary, named result set defined with `WITH ... AS (...)` that the main query can read like a table.

- Breaks a complex query into readable steps
- Can be combined with window functions and joins

---

## ▶️ How to Run

The queries run against a small practice database with three tables: `employees`, `departments`, and `sales`.

1. Create the tables — run `schema.sql`
2. Load the sample data — run `sample_data.sql`
3. Run any query file in `queries/` (or the project in `projects/`)

Works with MySQL, PostgreSQL, or SQLite. Note: the monthly-date examples use MySQL's `DATE_FORMAT()` (PostgreSQL: `TO_CHAR()`, SQLite: `strftime()`).

## 📂 File Index

| File | Contents |
| --- | --- |
| `schema.sql` | Table definitions for `employees`, `departments`, `sales` |
| `sample_data.sql` | Sample rows (18 employees, 5 departments, 18 sales) so every query returns results |
| `queries/1_basic_queries.sql` | SELECT, WHERE, ORDER BY, LIMIT |
| `queries/2_joins.sql` | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| `queries/3_aggregations.sql` | COUNT, SUM, AVG, MAX, MIN, GROUP BY |
| `queries/4_subqueries.sql` | Subqueries in WHERE / HAVING |
| `queries/5_window_functions.sql` | ROW_NUMBER, RANK, PARTITION BY |
| `queries/6_case_statements.sql` | CASE conditional logic |
| `queries/7_ctes.sql` | CTE examples (department averages, monthly revenue running total, top products) |
| `projects/sales-analysis.sql` | Mini project — see below |

## 📊 Projects

**[Sales Analysis](projects/sales-analysis.sql)** — business-style analysis queries on the practice database: top products by revenue, monthly revenue trend, revenue by category, department salary ranking, and top salespeople.

**AUTHOR**

**SAIKRISHNA ORUGANTI**
