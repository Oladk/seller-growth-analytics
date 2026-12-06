# Seller growth analytics: why most signed sellers never sell

A marketplace pays to acquire small sellers, signs them, then waits for them to sell. This repository builds a SQL warehouse from the raw exports of a Brazilian marketplace (about 100,000 orders and 8,000 seller leads) and answers eight business questions, one notebook each, for the teams that would act on them.

**Main finding: only 17.0% of signed sellers make a first sale within 30 days, and 43.8% within 90 days. The costliest gap is after signature: the company has already spent marketing and sales effort to sign these sellers, and most of them bring no revenue in their first three months.**

![Activation of signed sellers at 30, 60 and 90 days](reports/figures/activation_rates.png)

Version française pour la direction : [note de décision](docs/decision_memo_fr.md)

## Key results

| Area | Result | Notebook |
|---|---|---|
| Business | 97,910 valid orders, 13.45M BRL of GMV, 137 BRL average basket (January 2017 to August 2018). GMV flat in 2018 | [05](notebooks/05_revenue_and_payments.ipynb) |
| Acquisition | 13.0% of 2018 leads sign, in a median of 12 days. Search and direct traffic convert at 14% to 15%, social at 6.3% | [02](notebooks/02_acquisition_funnel.ipynb) |
| Activation | 17.0% / 32.6% / 43.8% of signed sellers sell within 30 / 60 / 90 days. Paid search sellers activate more than organic search sellers (55.5% vs 39.9%, p = 0.004) | [03](notebooks/03_seller_activation.ipynb) |
| Concentration | The top 10% of sellers make 67.4% of GMV. 499 "At risk" sellers, who stopped selling about 7 months ago, made 12.5% of it | [05](notebooks/05_revenue_and_payments.ipynb), [07](notebooks/07_seller_segmentation.ipynb) |
| Experience | 9.2% bad reviews on time, 67.7% to 80.2% from 4 days late | [06](notebooks/06_customer_experience.ipynb) |

**Recommendations**

1. **Seller Success:** test a "first sale" call in the first 14 days after signature. The test is sized: about 270 sellers per group, 4 months ([notebook 08](notebooks/08_experiment_design.ipynb), [experiment brief](docs/experiment_brief.md)).
2. **Seller Success:** call the 499 "At risk" sellers, largest GMV first. The list is produced by notebook 07.
3. **Growth and Sales:** report every channel on activated sellers, not only on contracts.
4. **Logistics:** prepare for peaks. Late deliveries reach 12% to 19% at Black Friday and in February and March, against 1% to 8% in most months.
5. **Data Engineering:** log the steps between signature and first sale ([tracking plan](docs/tracking_plan.md)). Today 56% of signed sellers have no sale after 90 days and we cannot see where they stop.

## Dashboard

A four-page Power BI report (Executive, Acquisition and activation, Retention and segments, Revenue and payments) reads the Parquet exports of the warehouse. Screenshots, model and how to open it: [dashboard/](dashboard/README.md).

![Power BI executive overview](dashboard/screenshots/1_executive_overview.png)

## The case

Olist is a Brazilian marketplace that lets small shops sell on large e-commerce sites. Sellers come through a funnel: a seller fills a form on a landing page (marketing qualified lead), a sales development rep qualifies them, a sales rep closes the contract. Leadership asks: where do good sellers come from, do signed sellers actually sell, how does money flow, and what hurts buyers?

## Who reads what

| Team | Question | Start here |
|---|---|---|
| Leadership | Where should the next effort go? | [Decision memo (French)](docs/decision_memo_fr.md), [KPI tree](docs/kpi_dictionary.md) |
| Growth / Marketing | Which channels bring sellers who sell? | [02 Acquisition funnel](notebooks/02_acquisition_funnel.ipynb), [03 Activation](notebooks/03_seller_activation.ipynb) |
| Sales | Contracts, time to close, reps | [02 Acquisition funnel](notebooks/02_acquisition_funnel.ipynb) |
| Seller Success | Who to call, and with what | [03 Activation](notebooks/03_seller_activation.ipynb), [07 Segmentation](notebooks/07_seller_segmentation.ipynb) |
| Product | What blocks sellers, what to test | [04 Retention](notebooks/04_retention_cohorts.ipynb), [08 Experiment design](notebooks/08_experiment_design.ipynb), [tracking plan](docs/tracking_plan.md) |
| Logistics and Operations, Customer Service | What late deliveries cost | [06 Customer experience](notebooks/06_customer_experience.ipynb) |
| Finance and Payments | GMV, payment methods, reconciliation | [05 Revenue and payments](notebooks/05_revenue_and_payments.ipynb), [01 Data reliability](notebooks/01_data_reliability.ipynb) |
| Data Engineering | Can we trust the tables? | [01 Data reliability](notebooks/01_data_reliability.ipynb), [data issues log](docs/data_issues_log.md) |

A one-page summary per team is in the [stakeholder briefs](docs/stakeholder_briefs.md).

## Method

Everything after the download is SQL, run on DuckDB. The SQL is written to stay close to PostgreSQL.

```mermaid
flowchart LR
    A[10 CSV exports<br/>orders, payments, reviews,<br/>sellers, leads, deals] --> B[sql/00_raw<br/>typed copy]
    B --> C[sql/01_staging<br/>cleaning rules]
    C --> D[sql/02_marts<br/>star schema]
    D --> E[sql/checks<br/>blocking checks]
    D --> F[sql/03_analyses<br/>one query per question]
    D --> G[sql/04_exports<br/>Parquet for Power BI]
    F --> H[8 notebooks<br/>findings and actions]
```

**Data model (marts):** `fct_orders`, `fct_order_items`, `fct_payments`, `fct_seller_funnel` (one row per lead, from first contact to first sale), `dim_seller`, `dim_customer`, `dim_date`.

**Rules that change the numbers** (all in the [data issues log](docs/data_issues_log.md)):

- Customers are counted on `customer_unique_id`. On `customer_id`, repeat purchase would be 0% instead of 3.04%.
- Activation within N days only counts sellers whose full N-day window is in the data (right censoring).
- Channel conversion uses 2018 leads, because contracts were only recorded from December 2017.
- GMV uses item prices, because 250 orders do not reconcile with their payments.

**SQL used, by question:** `PERCENTILE_CONT` for time to close, `ROW_NUMBER` for first sales, `FILTER` for windowed activation, `DATE_DIFF` and `FIRST_VALUE` for cohorts, `LAG` for month-on-month GMV, cumulative `SUM OVER` for concentration, `LEFT JOIN` and `HAVING` for reconciliation, `NTILE` for RFM. The notebooks print the main queries they run.

**Statistics** stay simple: a two-proportion z-test where a difference between groups is claimed, and a standard sample size calculation (`statsmodels`) for the experiment.

## Applying this to an African digital marketplace

The same questions apply to a platform where creators sell digital products and buyers pay by Mobile Money, as in much of French-speaking Africa:

- **Activation stays the key metric:** share of new creators with a first sale within 30 days, and the steps before it (store created, first product published, first payment link shared).
- **Boleto behaves like a Mobile Money payment request:** the buyer confirms later, or never. Approval delay and the share of payment requests never confirmed become core Finance KPIs, by operator.
- **Installments are rare, payment failures are not:** the payment mix chapter becomes a payment success chapter (success rate by operator and country, failure reasons).
- **Delivery delay becomes payout delay:** for digital products the buyer gets the file at once; the seller's trust depends on how fast they are paid.
- **Currencies without decimals** (XOF, XAF) and several countries per platform change the KPI dictionary, not the method.

## Repository map

```
├── notebooks/        8 notebooks, one per question, executed with outputs
├── dashboard/        Power BI report (PBIP project) and screenshots
├── sql/
│   ├── 00_raw/       load the CSV files with explicit types
│   ├── 01_staging/   cleaning rules, one view per source
│   ├── 02_marts/     star schema
│   ├── 03_analyses/  one query (or more) per question
│   ├── 04_exports/   Parquet files for Power BI
│   └── checks/       data quality checks run on every load
├── docs/             charter, KPI dictionary, data issues log, stakeholder briefs,
│                     decision memo (FR), experiment brief, tracking plan
├── reports/figures/  charts used in the notebooks and in this README
└── scripts/          data download, warehouse build, full rerun
```

## How to rerun

```bash
python -m venv .venv
.venv/Scripts/activate            # Windows. On macOS or Linux: source .venv/bin/activate
pip install -r requirements.txt
python scripts/run_all.py         # downloads the data, builds the warehouse, executes the 8 notebooks
```

The download uses the Kaggle API, which needs a free Kaggle account and an API token ([instructions](https://www.kaggle.com/docs/api)). `scripts/run_pipeline.py` alone rebuilds the warehouse and stops if a blocking quality check fails.

## Limits

- The data covers 2016 to 2018. The value is in the method: checking the data, defining KPIs once, handling censoring, and turning results into actions per team.
- The leads are a random sample of 8,000, and the order data is a public sample: only 380 of the 842 signed sellers appear in the orders. Activation and repeat rates are floors; comparisons between groups are more reliable than levels.
- There are no costs, commissions or refunds: GMV is not net revenue, and channels cannot be compared on cost per seller.
- Differences between channels and segments are associations, not causes. The onboarding test in notebook 08 is how a cause would be measured.

## Data

Brazilian E-Commerce Public Dataset by Olist and Marketing Funnel by Olist, published by Olist on Kaggle under the CC BY-NC-SA 4.0 license:

- <https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce>
- <https://www.kaggle.com/datasets/olistbr/marketing-funnel-olist>

The data is not included in this repository and is downloaded from the source by `scripts/get_data.py`.

Code and documentation: MIT License.

## Author

Ronald Oladé Dossou-Kohi, data analyst, Cotonou. [LinkedIn](https://www.linkedin.com/in/ronald-dossoukohi) · [GitHub](https://github.com/Oladk)
