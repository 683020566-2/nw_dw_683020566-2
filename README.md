# nw_dw_683020566-2
ชนันธร พอนรัมย์

# Northwind ELT

โปรเจกต์นี้ใช้ Python, DuckDB และ dbt เพื่อโหลดข้อมูล Northwind เข้า data warehouse

## สร้าง Python environment

``` python
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## รัน pipeline

```bash
python scripts/data_extract.py
python scripts/load_raw.py
dbt run
python scripts/query.py "SELECT * FROM warehouse.dim_product LIMIT 5"
python scripts/query.py queries/q1_revenue_by_category_month.sql
```
