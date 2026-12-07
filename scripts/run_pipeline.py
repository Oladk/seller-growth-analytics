"""Construit l'entrepôt : brut -> staging -> marts -> contrôles qualité -> exports.

Chaque étape est un fichier SQL de sql/, exécuté dans l'ordre des noms. Ce script se contente
de les lancer et d'afficher le nombre de lignes : toute la logique reste en SQL.

Utilisation (depuis la racine du dépôt) :  python scripts/run_pipeline.py
"""
from pathlib import Path
import os

import duckdb

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)                                  # les fichiers SQL utilisent des chemins relatifs à la racine du dépôt
Path("warehouse").mkdir(exist_ok=True)
Path("data/exports").mkdir(parents=True, exist_ok=True)

con = duckdb.connect("warehouse/olist.duckdb")

for layer in ["00_raw", "01_staging", "02_marts"]:
    for sql_file in sorted(Path("sql", layer).glob("*.sql")):
        con.execute(sql_file.read_text(encoding="utf-8"))
        print(f"exécuté : {sql_file}")

print("\nNombre de lignes")
tables = con.sql("""
    SELECT table_schema, table_name FROM information_schema.tables
    WHERE table_schema IN ('raw', 'marts') ORDER BY table_schema, table_name
""").fetchall()
for schema, table in tables:
    n = con.sql(f"SELECT COUNT(*) FROM {schema}.{table}").fetchall()[0][0]
    print(f"  {schema}.{table:<28} {n:>9,}")

print("\nContrôles de qualité des données")
checks = con.sql(Path("sql/checks/data_quality_checks.sql").read_text(encoding="utf-8")).df()
print(checks.to_string(index=False))
blocking = checks[(checks.severity == "bloquant") & (checks.failing_rows > 0)]
if not blocking.empty:
    raise SystemExit("Un contrôle bloquant a échoué, voir ci-dessus.")

for sql_file in sorted(Path("sql", "04_exports").glob("*.sql")):
    con.execute(sql_file.read_text(encoding="utf-8"))
    print(f"\nexécuté : {sql_file}")

con.close()
print("\nPipeline terminé.")
