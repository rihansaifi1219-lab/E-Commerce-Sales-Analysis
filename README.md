# E-Commerce Sales Analysis | SQL Project

## Project Overview
This beginner-to-intermediate portfolio project analyzes a sample e-commerce order dataset using **MySQL 8.0+**. It covers basic filtering, aggregations, business rules with `CASE WHEN`, table relationships with `JOIN`, Common Table Expressions (CTEs), and a window function.

## Dataset
- 30 sample order records
- 11 columns: order ID, order date, customer ID/name, city, category, product, quantity, unit price, payment method, and order status
- Date range: January–March 2026

## Business Rule
For sales/revenue analysis, only orders with `order_status = 'Delivered'` are counted as realized sales. Cancelled and Returned orders are excluded from delivered revenue. Questions that explicitly count all order records are labelled accordingly.

## Tools
- MySQL 8.0+
- SQL

## Project Files
- `ecommerce_sales_analysis.sql` — database setup, sample data, normalized tables, and 15 analysis queries
- `ecommerce_orders.csv` — source dataset

## How to Run
1. Open MySQL Workbench (or another MySQL 8.0+ client).
2. Open `ecommerce_sales_analysis.sql`.
3. Execute the full script.
4. The script creates the `ecommerce_sales_analysis` database, loads the sample data, creates `customers` and `orders` tables, and runs the 15 questions.
5. Run individual query sections again to inspect each result.

## Analysis Questions

### Level 1 — Basic SQL
1. Retrieve all delivered orders.
2. Find customers from Meerut or Noida.
3. Find products priced between 500 and 1500.
4. Retrieve delivered Electronics orders.
5. Find customers whose name starts with A or who live in Delhi; sort by latest order date.

### Level 2 — Intermediate SQL
6. Calculate category-wise delivered revenue and filter categories above 2000.
7. Count order records by payment method.
8. Classify order values as Low, Medium, or High using `CASE WHEN`.
9. Find customers with more than one delivered order.
10. Calculate city-wise delivered sales and classify sales levels.

### Level 3 — Advanced SQL
11. Join customer and order tables to display delivered order details.
12. Calculate each customer's delivered order count and sales.
13. Use a CTE and `CASE WHEN` to segment customers by delivered sales.
14. Use a CTE and JOIN to find the top three cities by delivered sales.
15. Use `DENSE_RANK()` to find the top two products in each category.

## Skills Demonstrated
`SELECT`, `WHERE`, `IN`, `BETWEEN`, `LIKE`, `AND`, `OR`, `ORDER BY`, `SUM`, `COUNT`, `GROUP BY`, `HAVING`, `CASE WHEN`, `INNER JOIN`, CTEs, foreign keys, and window functions (`DENSE_RANK`).

## Notes
This is a practice dataset and a learning project. The results describe only the supplied sample data and should not be interpreted as real company performance. Be prepared to explain the business rule, table design, and query logic in an interview.
