-- Export the star schema to Parquet for the Power BI report (dashboard/).
COPY marts.fct_orders        TO 'data/exports/fct_orders.parquet'        (FORMAT parquet);
COPY marts.fct_order_items   TO 'data/exports/fct_order_items.parquet'   (FORMAT parquet);
COPY marts.fct_payments      TO 'data/exports/fct_payments.parquet'      (FORMAT parquet);
COPY marts.fct_seller_funnel TO 'data/exports/fct_seller_funnel.parquet' (FORMAT parquet);
COPY marts.dim_seller        TO 'data/exports/dim_seller.parquet'        (FORMAT parquet);
COPY marts.dim_customer      TO 'data/exports/dim_customer.parquet'      (FORMAT parquet);
COPY marts.dim_date          TO 'data/exports/dim_date.parquet'          (FORMAT parquet);
