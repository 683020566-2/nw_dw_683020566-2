from pathlib import Path

import duckdb
import pandas as pd
import streamlit as st

PROJECT_DIR = Path(__file__).resolve().parent
DATABASE_PATH = PROJECT_DIR / "northwind_dw.duckdb"
RAW_DATABASE_PATH = PROJECT_DIR / "northwind.duckdb"
TABLES_QUERY = """
    SELECT
        CASE
            WHEN table_catalog = 'northwind_raw' THEN 'raw'
            ELSE table_schema
        END AS layer,
        table_catalog,
        table_schema,
        table_name,
        table_type
    FROM information_schema.tables
    WHERE (
        (table_catalog = 'northwind_raw' AND table_schema = 'raw')
        OR (
            table_catalog = 'northwind_dw'
            AND table_schema IN ('staging', 'warehouse')
        )
    )
      AND table_type IN ('BASE TABLE', 'VIEW')
    ORDER BY layer, table_name
"""

st.set_page_config(page_title="Northwind Warehouse", page_icon="📊")

st.markdown(
    '<h1>Hello world: This is my streamlit app: '
    '<span style="color: #ADD8E6;">Miss Chananthon Pornram</span> '
    '<span style="color: #FFC0CB;"> Id: 683020566-2</span></h1>',
    unsafe_allow_html=True,
)

st.subheader("ตารางทั้งหมดใน Warehouse")

if not DATABASE_PATH.is_file():
    st.error(f"Database file not found: {DATABASE_PATH}")
    st.stop()
if not RAW_DATABASE_PATH.is_file():
    st.error(f"Raw database file not found: {RAW_DATABASE_PATH}")
    st.stop()

connection = duckdb.connect(str(DATABASE_PATH), read_only=True)
try:
    connection.execute(
        "ATTACH ? AS northwind_raw (READ_ONLY)", [str(RAW_DATABASE_PATH)]
    )
    tables = connection.execute(TABLES_QUERY).fetchall()
    table_rows = []
    for layer, catalog, schema, table_name, table_type in tables:
        escaped_catalog = catalog.replace('"', '""')
        escaped_schema = schema.replace('"', '""')
        escaped_table = table_name.replace('"', '""')
        row_count = connection.execute(
            f'SELECT count(*) FROM "{escaped_catalog}"."{escaped_schema}"."{escaped_table}"'
        ).fetchone()[0]
        column_count = connection.execute(
            """
            SELECT count(*)
            FROM information_schema.columns
            WHERE table_catalog = ? AND table_schema = ? AND table_name = ?
            """,
            [catalog, schema, table_name],
        ).fetchone()[0]
        table_rows.append(
            [layer, table_name, table_type, row_count, column_count]
        )
finally:
    connection.close()

if tables:
    tables_df = pd.DataFrame(
        table_rows,
        columns=["Schema", "Table", "Type", "Row Count", "Column Count"],
    )
    layer_counts = tables_df["Schema"].value_counts()
    st.markdown(
        f"### ทั้งหมด {len(tables_df)} ตาราง"
    )
    raw_col, staging_col, warehouse_col = st.columns(3)
    raw_col.metric("raw", f"{layer_counts.get('raw', 0)} ตาราง")
    staging_col.metric("staging", f"{layer_counts.get('staging', 0)} ตาราง")
    warehouse_col.metric("warehouse", f"{layer_counts.get('warehouse', 0)} ตาราง")
    table_height = (len(tables_df) + 1) * 35
    st.dataframe(
        tables_df,
        hide_index=True,
        use_container_width=True,
        height=table_height,
    )
else:
    st.info("No tables found in the warehouse")