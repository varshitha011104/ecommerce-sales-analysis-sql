# E-Commerce Sales Analysis Using SQL

## Project Overview

This project analyzes e-commerce sales data using MySQL to evaluate sales performance, customer behavior, product performance, profitability, and key business KPIs.
The project demonstrates practical SQL skills including joins, aggregations, subqueries, CTEs, CASE statements, and window functions.

## Business Objectives

- Analyze total revenue and overall sales performance
- Identify best-selling products
- Identify top customers by spending
- Analyze monthly revenue trends
- Evaluate category performance
- Identify repeat customers
- Calculate Average Order Value (AOV)
- Analyze product profitability
- Analyze regional sales performance
- Analyze order cancellation patterns
- Segment customers based on spending

## Tools & Technologies

- MySQL
- SQL
- MySQL Workbench

## Database Structure

The database contains four relational tables:

- Customers
- Categories
- Products
- Orders

### Relationships

- Customers → Orders
- Categories → Products
- Products → Orders

## Data Quality Checks

Performed data quality checks for:

- Number of customers
- Number of products
- Number of orders
- Missing values
- Duplicate order IDs

## Sales Analysis

Analyzed key sales metrics including:

- Total Revenue
- Total Orders
- Total Units Sold
- Average Order Value
- Monthly Revenue
- Revenue by State
- Revenue by Payment Method

## Product Analysis

Analyzed product performance including:

- Top-selling products
- Products generating the highest revenue
- Overall product rankings
- Top 3 products within each category
- Product profit margins

## Customer Analysis

Analyzed customer behavior including:

- Top customers by spending
- Repeat customers
- Customers spending above average
- Customer segmentation based on spending

## Profitability Analysis

Calculated:

- Total Profit
- Product-level Profit
- Profit Margin Percentage

## Advanced SQL Analysis

The project uses advanced SQL techniques including:

- Common Table Expressions (CTEs)
- Window Functions
- `RANK()`
- `LAG()`
- Subqueries
- `CASE` statements
- `JOIN`
- `GROUP BY`
- Aggregate Functions
- Conditional calculations

## Key Business Insights

The analysis helps identify:

- High-performing products
- High-value customers
- Monthly revenue trends
- Profitable products
- Customer purchasing patterns
- Cancellation patterns
- Regional sales performance

## Screenshots

### 1. Database Structure

![Database Structure](screenshots/01_database_structure.png)

### 2. Sales KPIs

![Sales KPIs](screenshots/02_sales_kpis.png)

### 3. Top Products

![Top Products](screenshots/03_top_products.png)

### 4. Category Performance

![Category Performance](screenshots/04_category_performance.png)

### 5. Monthly Revenue

![Monthly Revenue](screenshots/05_monthly_revenue.png)

### 6. Customer Segmentation

![Customer Segmentation](screenshots/06_customer_segmentation.png)

### 7. Month-over-Month Revenue Growth

![Month-over-Month Revenue Growth](screenshots/07_month_over_month_growth.png)

## Project Files

- `ecommerce_sales_analysis.sql` — Complete SQL analysis
- `README.md` — Project documentation
- `screenshots/` — Query results and database visuals

## How to Run the Project

1. Install MySQL and MySQL Workbench.
2. Open `ecommerce_sales_analysis.sql` in MySQL Workbench.
3. Create the required database.
4. Create the tables and insert the dataset.
5. Execute the SQL queries to perform the analysis.
6. Review the query results and business metrics.

## SQL Skills Demonstrated

This project demonstrates practical experience with:

- Data extraction
- Data cleaning and validation
- Relational database analysis
- SQL joins
- Aggregations
- Business KPI calculations
- Customer segmentation
- Profitability analysis
- Time-based analysis
- CTEs
- Subqueries
- Window functions
- Business-oriented data analysis
