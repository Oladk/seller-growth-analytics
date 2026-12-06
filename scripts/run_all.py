"""Rebuild everything: download the data if needed, build the warehouse, then execute every notebook in order.

Usage (from the repository root):  python scripts/run_all.py
"""
from pathlib import Path
import subprocess
import sys

import nbformat
from nbclient import NotebookClient

ROOT = Path(__file__).resolve().parents[1]
subprocess.run([sys.executable, str(ROOT / "scripts" / "get_data.py")], check=True)
subprocess.run([sys.executable, str(ROOT / "scripts" / "run_pipeline.py")], check=True)

for path in sorted((ROOT / "notebooks").glob("[0-9][0-9]_*.ipynb")):
    print("Running", path.name)
    nb = nbformat.read(path, as_version=4)
    NotebookClient(nb, timeout=900, kernel_name="python3",
                   resources={"metadata": {"path": str(path.parent)}}).execute()
    nbformat.write(nb, path)
print("All notebooks executed.")
