# How to Run the Project

Requirements: MySQL 8.0 or later. Python 3 is optional (only to regenerate data, outputs or charts).

## Option A: MySQL command line
From the project root folder:

```bash
mysql -u root -p < sql/00_run_all.sql
mysql -u root -p --table cognevance_ecommerce < sql/05_basic_queries.sql
```
`00_run_all.sql` builds the schema, data, views, procedures and indexes. Then run any of files 04 to 08 and 11 the same way.

## Option B: MySQL Workbench
Use **File > Open SQL Script**, then the lightning-bolt button. Run in this order: `01`, `02`, `03`, then `04` to `08`.
Then run `10` (once only), `09` and `11`.

## Option C: restore the dump
```bash
mysql -u root -p < database/cognevance_ecommerce_dump.sql
```
The dump already contains the indexes, so use Option A if you want the "before indexing" screenshot.

## Regenerate everything (optional)
```bash
python3 scripts/generate_data.py
mysql -u root -p < sql/00_run_all.sql
python3 scripts/run_queries.py -u root -pYOURPASSWORD
pip install matplotlib
python3 scripts/make_charts.py -u root -pYOURPASSWORD
```

## Common errors
- *Duplicate key name* in `10_indexes.sql`: the indexes already exist. Re-run `00_run_all.sql` to start fresh.
- *Failed to open file* with `SOURCE`: you are not in the project root folder.
- *Test the update procedure:* `CALL sp_update_order_status(<id of a Shipped order>);` This changes data; re-run `00_run_all.sql` to reset.
