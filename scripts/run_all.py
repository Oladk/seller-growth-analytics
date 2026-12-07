"""Reconstruit tout : télécharge les données si besoin, construit l'entrepôt, puis exécute chaque notebook dans l'ordre.

Utilisation (depuis la racine du dépôt) :  python scripts/run_all.py
"""
import os
from pathlib import Path
import subprocess
import sys

import nbformat
from nbclient import NotebookClient

ROOT = Path(__file__).resolve().parents[1]
ENV = {**os.environ, "PYTHONUTF8": "1"}   # accents corrects dans la console Windows
subprocess.run([sys.executable, str(ROOT / "scripts" / "get_data.py")], check=True, env=ENV)
subprocess.run([sys.executable, str(ROOT / "scripts" / "run_pipeline.py")], check=True, env=ENV)

for path in sorted((ROOT / "notebooks").glob("[0-9][0-9]_*.ipynb")):
    print("Exécution :", path.name)
    nb = nbformat.read(path, as_version=4)
    NotebookClient(nb, timeout=900, kernel_name="python3",
                   resources={"metadata": {"path": str(path.parent)}}).execute()
    nbformat.write(nb, path)
print("Tous les notebooks ont été exécutés.")
