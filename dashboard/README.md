# Power BI report

Four pages, one per audience. The report reads the Parquet files written by `sql/04_exports/` and `scripts/run_pipeline.py`, so every figure comes from the same SQL as the notebooks.

| Page | For | What it shows |
|---|---|---|
| Executive overview | Leadership | GMV, orders, basket, buyers, active sellers, late deliveries, reviews; GMV and late deliveries per month; payment methods; late deliveries by state |
| Acquisition and activation | Growth, Sales, Seller Success | 2018 leads, contracts, conversion, days to close, activation at 30 / 60 / 90 days; conversion by channel; activation by channel and by type of lead |
| Retention and segments | Product, Seller Success | Seller retention by monthly cohort; the six seller segments with their share of sellers and of GMV |
| Revenue and payments | Finance and Payments | Amount paid per month by method, share of orders, average basket per month, freight share, hours to payment approval |

![Executive overview](screenshots/1_executive_overview.png)

![Acquisition and activation](screenshots/2_acquisition_and_activation.png)

![Retention and segments](screenshots/3_retention_and_segments.png)

![Revenue and payments](screenshots/4_revenue_and_payments.png)

## Open it

1. Build the warehouse first: `python scripts/run_pipeline.py`. This writes the Parquet files to `data/exports/`.
2. Open `seller_growth.pbip` in Power BI Desktop. No Power BI account is needed.
3. The `DataFolder` parameter holds the path to `data/exports/` on the machine where the report was built. Change it to your own path: Home > Transform data > Edit parameters. Keep the final backslash.
4. Click Refresh.

The report is saved as a Power BI project (PBIP): the model and the pages are text files, so changes show up line by line in Git.

## Model

Star schema, the same as in the warehouse:

- Facts: `fct_orders`, `fct_order_items`, `fct_payments`, `fct_seller_funnel`
- Dimensions: `dim_date`, `dim_seller`, `dim_customer`
- Analysis tables from `sql/03_analyses/`: `seller_cohorts` (Q3) and `seller_rfm` (Q6)

Order facts are filtered to January 2017 to August 2018, the window used in the notebooks. The measures (DAX) follow the definitions in the [KPI dictionary](../docs/kpi_dictionary.md): for example, GMV counts item prices of valid orders, buyers are counted on `customer_unique_id`, and activation at N days only counts sellers whose full N-day window is in the data.

## Reading notes

- Active sellers (3,029) counts sellers with a sale between January 2017 and August 2018. The segments (3,053 sellers) include every seller with a sale up to August 2018, 2016 included, as in notebook 07.
- Late deliveries by state show all 27 states. Small states can have high rates on few orders; notebook 06 compares only states with at least 1,000 orders.
