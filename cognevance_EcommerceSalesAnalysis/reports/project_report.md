# Project Report: E-Commerce Sales Analysis using SQL

## 1. Objective
Design an e-commerce database and use SQL to analyse sales, customers and revenue growth.

## 2. Tools
MySQL 8.0, Python 3 (data generation and charts), Git and GitHub.

## 3. Workflow
1. Designed six related tables ([schema](../docs/database_schema.md)).
2. Generated reproducible synthetic data for 2024-2025 and saved it as CSV and SQL inserts.
3. Demonstrated INSERT, UPDATE and DELETE inside a rolled-back transaction.
4. Analysed data with filters, joins, grouping, subqueries, CTEs and window functions.
5. Built three views, five stored procedures and three indexes.
6. Produced the [sales report](sales_report.md) and [business insights](business_insights.md).

## 4. Task coverage (Level 2)
| Assignment task | Where |
|---|---|
| 1. E-commerce database | `sql/01`, `sql/02`, `data/` |
| 2. Data analysis queries | `sql/05`, `sql/08` |
| 3. JOIN, GROUP BY, HAVING, subqueries | `sql/06`, `sql/07` |
| 4. Trends, purchases, revenue growth | `sql/08` |
| 5. Monthly and yearly reports | `sql/08`, `sql/09`, `sales_report.md` |
| 6. Views and stored procedures | `sql/03`, `sql/09`, `sql/11` |
| 7. Insights and recommendations | `business_insights.md` |

## 5. Queries and outputs
Every numbered query is explained with its output in [query_explanations.md](query_explanations.md).

## 6. Testing
Run on MySQL 8.0.46 (Ubuntu). All numbered queries executed. No order predates its customer's signup, and every payment
amount equals its order lines. The update procedure accepted a Shipped order and rejected a repeated and a
non-existent order. The database dump was restored successfully. Not tested on Windows or in MySQL Workbench.

## 7. Indexing result
For a one-week date filter, EXPLAIN changed from a full scan (estimated 1,977 rows) to a range scan on
`idx_orders_date` (estimated 33 rows). This shows the access plan; execution time was not benchmarked.

## 8. Conclusion and future work
The database answers the main sales and customer questions. Next steps: return reasons, shipping and marketing costs,
and a Power BI dashboard.
