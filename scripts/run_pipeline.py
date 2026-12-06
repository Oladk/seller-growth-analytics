"""Build the warehouse: raw -> staging -> marts -> quality checks -> exports.

Every step is a SQL file in sql/, run in name order. This script only runs them
and prints row counts, so the logic stays in SQL.

Usage (from the repository root):  python scripts/run_pipeline.py
"""
from pathlib import Path
import os

import duckdb

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)                                  # SQL files use paths relative to the repo root
Path("warehouse").mkdir(exist_ok=True)
Path("data/exports").mkdir(parents=True, exist_ok=True)

con = duckdb.connect("warehouse/olist.duckdb")

for layer in ["00_raw", "01_staging", "02_marts"]:
    for sql_file in sorted(Path("sql", layer).glob("*.sql")):
        con.execute(sql_file.read_text(encoding="utf-8"))
        print(f"ran {sql_file}")

print("\nRow counts")
tables = con.sql("""
    SELECT table_schema, table_name FROM information_schema.tables
    WHERE table_schema IN ('raw', 'marts') ORDER BY table_schema, table_name
""").fetchall()
for schema, table in tables:
    n = con.sql(f"SELECT COUNT(*) FROM {schema}.{table}").fetchall()[0][0]
    print(f"  {schema}.{table:<28} {n:>9,}")

print("\nData quality checks")
checks = con.sql(Path("sql/checks/data_quality_checks.sql").read_text(encoding="utf-8")).df()
print(checks.to_string(index=False))
blocking = checks[(checks.severity == "blocking") & (checks.failing_rows > 0)]
if not blocking.empty:
    raise SystemExit("Blocking data quality check failed, see above.")

for sql_file in sorted(Path("sql", "04_exports").glob("*.sql")):
    con.execute(sql_file.read_text(encoding="utf-8"))
    print(f"\nran {sql_file}")

# Two analysis results are also exported for the report (cohorts and seller segments).
# They are read from sql/03_analyses, so the logic lives in one place.
for name, export in [("q3_seller_cohorts", "seller_cohorts"), ("q6_seller_rfm", "seller_rfm")]:
    query = Path("sql", "03_analyses", f"{name}.sql").read_text(encoding="utf-8").strip().rstrip(";")
    con.execute(f"COPY ({query}\n) TO 'data/exports/{export}.parquet' (FORMAT parquet)")
    print(f"exported {name} to data/exports/{export}.parquet")

con.close()
print("\nPipeline finished.")
