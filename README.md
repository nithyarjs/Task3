# E-Commerce Sales Data Analysis using SQL

## Project Overview
This project focuses on analysing e-commerce sales data using SQL and MySQL Workbench. SQL queries are used to retrieve, filter, organise, and analyse data from multiple tables to gain useful insights into customers, products, orders, and sales performance.

## Objective
To perform data analysis using SQL concepts such as filtering, sorting, grouping, aggregate functions, joins, subqueries, views, and indexes.

## Tools and Technologies
- MySQL
- MySQL Workbench
- SQL

## Database Structure
The project uses the following four tables:

1. **Customers** – Stores customer details such as name, email, city, and country.
2. **Products** – Stores product details such as product name, category, and price.
3. **Orders** – Stores order IDs, customer IDs, and order dates.
4. **Order_Items** – Stores product IDs, order IDs, and quantities purchased.

## SQL Concepts Implemented

### 1. Basic SQL Queries
- SELECT – Retrieve records from tables.
- WHERE – Filter records based on conditions.
- ORDER BY – Sort records.
- GROUP BY – Group records based on common values.

### 2. Aggregate Functions
- SUM() – Calculate total revenue and quantity sold.
- AVG() – Calculate average product price.
- COUNT() – Count customers, products, and orders.

### 3. JOIN Operations
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Multiple table JOIN operations.

### 4. Subqueries
- Find products priced above the average price.
- Retrieve customers who have placed orders.
- Find products that have been ordered.
- Identify orders with above-average quantities.

### 5. Views
Created a `Sales_Analysis` view to combine customer, order, product, quantity, and revenue information.

### 6. Indexes
Created indexes on:
- Customers(city)
- Orders(customer_id)
- Order_Items(product_id)

Indexes help improve data retrieval performance for relevant queries.

## Project Files

```text
E-Commerce-Sales-Data-Analysis/
│
├── Task3_SQL_Data_Analysis.sql
├── README.md
└── Screenshots/
    ├── Basic_Queries.png
    ├── Aggregate_Functions.png
    ├── Joins.png
    ├── Subqueries.png
    ├── Views.png
    └── Indexes.png
```

## Key Learning Outcomes
- Learned to write and execute SQL queries.
- Understood how to retrieve and analyse relational data.
- Practised different types of JOIN operations.
- Used subqueries to solve analytical problems.
- Created views for simplified data access.
- Learned how indexes support query performance.

## Conclusion
This project provided practical experience in SQL-based data analysis using MySQL Workbench. It helped develop an understanding of relational databases and the use of SQL queries to analyse e-commerce sales data.

---

**Project:** E-Commerce Sales Data Analysis  
**Domain:** Data Analytics  
**Tool:** MySQL Workbench  
**Task:** Internship Task 3
