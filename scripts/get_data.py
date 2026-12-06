"""Download the two Olist datasets from Kaggle into data/raw/.

Needs a Kaggle account and an API token (see https://www.kaggle.com/docs/api).
This is the only step outside SQL: the Kaggle API needs authentication.
"""
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
RAW.mkdir(parents=True, exist_ok=True)

DATASETS = {
    "olistbr/brazilian-ecommerce": "olist_orders_dataset.csv",
    "olistbr/marketing-funnel-olist": "olist_closed_deals_dataset.csv",
}

for dataset, check_file in DATASETS.items():
    if (RAW / check_file).exists():
        print(f"{dataset}: already present, nothing to do.")
        continue
    subprocess.run(["kaggle", "datasets", "download", "-d", dataset, "-p", str(RAW), "--unzip"], check=True)
    print(f"{dataset}: downloaded to {RAW}")
