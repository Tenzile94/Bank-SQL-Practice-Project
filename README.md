# Bank-SQL-Practice-Project
This project contains practical SQL queries based on banking scenarios, focusing on customer information, credit contracts, banking transactions, and product analysis using Oracle SQL.
Bank -- SQL Practice Project
Project Overview
This project contains practical SQL queries based on banking scenarios.
It focuses on customer information, credit contracts, banking
transactions, and product analysis using Oracle SQL.
Database Tables
The project uses the following tables:
- CUSTOMER
- CREDIT_CONTRACT
- TRANSACTION
- PRODUCT
SQL Tasks & Concepts
1. Pension Customers with Active GTKR Loans
Identify customers who receive pension income and have an active credit
contract with the GTKR product code.

SQL Concepts: JOIN, WHERE, LIKE
2. Customers with Specific Account Number Conditions
Retrieve credit contracts associated with BRED or BBLK products where
account numbers contain both 1 and 9, but do not contain 19 or 91.

SQL Concepts: JOIN, IN, LIKE, NOT LIKE
3. POS Transactions by Region
Calculate the number of POS transactions for customers with BRED or BBLK
credit products, grouped by city or region.

SQL Concepts: Multiple JOINs, COUNT, GROUP BY
4. First Credit Contract per Customer
Find each customer's first credit contract date, corresponding contract
number, and CIF.

SQL Concepts: Subqueries, DENSE_RANK(), PARTITION BY
5. Top 3 Customers by Transaction Amount for Each Income Type
Identify the top three customers with the highest total transaction
amounts within each income category.

SQL Concepts: Aggregation, SUM(), GROUP BY, DENSE_RANK()
6. Customer Monthly Income
Retrieve each customer's CIF and monthly income using pension income
when available; otherwise, use salary income.

SQL Concepts: CASE WHEN
7. Average Customer Age by Product
Calculate the average customer age in months for each credit product.

SQL Concepts: JOIN, AVG(), MONTHS_BETWEEN(), ROUND(), GROUP BY
8. Active Customers with at Least Two Products by Region
Count active customers with at least two credit products across
different regions.

SQL Concepts: JOIN, GROUP BY, HAVING, COUNT()
9. Last Transaction per Customer
Retrieve the latest transaction date and transaction amount for each
customer.

SQL Concepts: ROW_NUMBER(), PARTITION BY, ORDER BY
10. Birkart Customers Without Installment Transactions
Identify Birkart customers who have performed at least one transaction
but have not made any installment transactions.

SQL Concepts: JOIN, Subqueries, ROW_NUMBER(), Filtering
Skills Demonstrated
- Oracle SQL
- Data Filtering
- INNER JOIN
- Aggregate Functions
- GROUP BY and HAVING
- CASE WHEN
- Subqueries
- Analytical Functions
- Ranking Functions
- Banking Data Analysis
Tools
- Oracle SQL
- Oracle SQL Developer
Project Purpose
The purpose of this project is to strengthen SQL querying skills through
practical banking scenarios and develop the ability to extract, analyze,
and interpret structured data for business-related tasks.
