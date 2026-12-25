# 🛒 E-Commerce Sales Analysis using SQL

An end-to-end MySQL project: database design, sample data, analytical queries, views, stored procedures, indexing and
business recommendations. Built for the Cognevance Technologies *Data Analysis with SQL* assignment (Level 2).

> The dataset is **synthetic**. Names, emails and sales are generated for learning purposes.

<img width="1430" height="585" alt="image" src="https://github.com/user-attachments/assets/20da0dc8-db8a-45ab-8933-ce7e6819d727" />


## Highlights
- 6 related tables, 250 customers, 36 products, 1,977 orders, 3,362 order lines (2024-2025)
- Revenue up **45.4%** year over year
- Electronics: **38.2%** of revenue but **14.8%** of gross profit
- Buyers with 6+ orders: **81.1%** of revenue

## SQL concepts
DDL and constraints · INSERT/UPDATE/DELETE · transactions · WHERE/ORDER BY/LIKE · aggregates · GROUP BY/HAVING ·
INNER/LEFT/RIGHT JOIN · subqueries · CTEs · window functions (LAG, RANK) · views · stored procedures · indexes and EXPLAIN

## Quick start
```bash
mysql -u root -p < sql/00_run_all.sql
mysql -u root -p --table cognevance_ecommerce < sql/08_sales_trends_reports.sql
```
Full instructions: [docs/setup_guide.md](docs/setup_guide.md)

## Structure
```text
cognevance_EcommerceSalesAnalysis/
├── sql/          00 run-all, 01 schema, 02 data, 03-11 analysis, views, procedures, indexes
├── data/         CSV dataset
├── database/     full database dump
├── reports/      project report, sales report, insights, query explanations, outputs/
├── docs/         schema (ER diagram) and setup guide
├── charts/       charts built from query results
├── screenshots/  capture checklist and screenshots
└── scripts/      data, output and chart generators
```

## Database
```mermaid
erDiagram
    categories ||--o{ products : groups
    customers  ||--o{ orders : places
    orders     ||--|{ order_items : contains
    products   ||--o{ order_items : "appears in"
    orders     ||--|| payments : "paid by"
```

## Reports
- [Project report](reports/project_report.md)
- [Sales report](reports/sales_report.md)
- [Business insights](reports/business_insights.md)
- [Query explanations and outputs](reports/query_explanations.md)

