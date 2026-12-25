# Screenshot Checklist

Run each query in MySQL Workbench, select it, press Ctrl+Enter, and capture the query together with its result grid
(Windows: Win+Shift+S, macOS: Cmd+Shift+4). Save the images in this folder with these names.

| File name | What to capture |
|---|---|
| 01_tables.png | `SHOW TABLES;` and the table list |
| 02_er_diagram.png | Database > Reverse Engineer > the diagram |
| 03_row_counts.png | `SELECT COUNT(*) FROM order_items;` |
| 04_crud.png | Q3 and Q5 |
| 05_aggregates.png | Q9 |
| 06_left_join.png | Q11 |
| 07_right_join.png | Q12 |
| 08_category.png | Q13 |
| 09_having_subquery.png | Q14 and Q16 |
| 10_monthly_report.png | Q18 |
| 11_growth.png | Q20 and Q21 |
| 12_views.png | `SHOW FULL TABLES WHERE Table_type = 'VIEW';` |
| 13_procedure.png | Q29 or Q32 |
| 14_explain_before_after.png | Q26 and Q28 (run `10_indexes.sql` on a database without the indexes) |

Workbench shows EXPLAIN and result grids slightly differently from the text files in `reports/outputs/`.
