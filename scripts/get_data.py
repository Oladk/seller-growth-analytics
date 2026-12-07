"""Télécharge les deux jeux de données Olist depuis Kaggle dans data/raw/.

Il faut un compte Kaggle et un jeton d'API (voir https://www.kaggle.com/docs/api).
C'est la seule étape hors SQL : l'API Kaggle demande une authentification.
"""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
RAW.mkdir(parents=True, exist_ok=True)

DATASETS = {
    "olistbr/brazilian-ecommerce": "olist_orders_dataset.csv",
    "olistbr/marketing-funnel-olist": "olist_closed_deals_dataset.csv",
}

for dataset, check_file in DATASETS.items():
    if (RAW / check_file).exists():
        print(f"{dataset} : déjà présent, rien à faire.")
        continue
    subprocess.run([sys.executable, "-m", "kaggle", "datasets", "download", "-d", dataset, "-p", str(RAW), "--unzip"], check=True)
    print(f"{dataset} : téléchargé dans {RAW}")
