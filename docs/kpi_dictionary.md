# KPI dictionary

One definition per metric. If a dashboard and a notebook disagree, this page is the reference.

## KPI tree

The north star is **GMV from active sellers**. Each branch is a lever owned by one team.

```mermaid
flowchart TD
    GMV[GMV per month] --> AS[Active sellers]
    GMV --> GPS[GMV per active seller]
    AS --> NEW[New sellers activated]
    AS --> RET[Sellers retained]
    NEW --> LEADS[Qualified leads<br/>Growth / Marketing]
    NEW --> CONV[Lead to contract conversion<br/>Sales]
    NEW --> ACT[Activation within 30 days<br/>Seller Success, Product]
    RET --> SRET[Seller retention by cohort<br/>Seller Success]
    GPS --> ORD[Orders per seller]
    GPS --> BASK[Average basket<br/>Growth]
    ORD --> LATE[Late delivery rate<br/>Logistics]
    ORD --> REV[Review score<br/>Customer Service]
    ORD --> PAY[Payment approval time<br/>Finance and Payments]
```

## Definitions

| KPI | Definition | Formula | Grain | Filters | Known limits |
|---|---|---|---|---|---|
| Valid order | An order that was not canceled and not unavailable | `order_status NOT IN ('canceled', 'unavailable')` | Order | | Status is the latest known status |
| GMV | Value of goods sold | Sum of item `price` on valid orders, freight excluded | Item, summed by period | Analysis window | Not net revenue: no commission, refund or chargeback data. Payment amounts are not used (see data issues log, DI-01) |
| Average basket | Average GMV per valid order | GMV / valid orders | Order | Analysis window | |
| Freight share | Share of what customers pay that goes to freight | freight / (GMV + freight) | Order | Analysis window | |
| Buyers | Distinct people who placed at least one valid order | `COUNT(DISTINCT customer_unique_id)` | Customer | Analysis window | Never `customer_id`, which changes at every order (DI-06) |
| Active sellers | Sellers with at least one item in a valid order in the period | `COUNT(DISTINCT seller_id)` | Seller | Period | |
| Lead to contract conversion | Share of qualified leads that signed | contracts / leads, by month of first contact | Lead | Leads first contacted from January 2018 | Contracts are only recorded from December 2017 (DI-07) |
| Days to close | Time from first contact to contract | `won_date - first_contact_date` | Lead | Signed leads | |
| Activation within N days | Share of signed sellers whose first valid sale came no later than N days after signature | activated / sellers with the full N-day window observed | Signed seller | `won_at + N days <= 2018-08-31` | A floor: orders are a public sample (DI-08) |
| Days to first sale | Time from contract to first valid sale | `first_sale_at - won_at` | Signed seller who sold | | Same as above |
| Seller retention, month k | Share of a first-sale cohort with at least one valid sale k months later | active sellers in month k / cohort size | Seller, by cohort | | Activity = at least one sale, whatever its size |
| Repeat purchase rate | Share of buyers with 2 or more valid orders | buyers with 2+ orders / buyers | Customer | | |
| Late delivery rate | Share of delivered orders delivered after the promised date | `delivered_at::date > estimated_delivery_at::date` | Order | Delivered orders | Recent months under-count late orders still in transit |
| Bad review rate | Share of reviewed orders with 1 or 2 stars | reviews with score <= 2 / reviewed orders | Order | Latest review per order (DI-03) | |
| Payment approval time | Hours from purchase to payment approval | `approved_at - purchased_at` | Order | Approved orders | |
| GMV concentration | Share of GMV made by the top x% of sellers | cumulative GMV of sellers ranked by GMV | Seller | Analysis window | |
| RFM segment | Seller segment from recency, frequency, monetary quintiles | `NTILE(5)` on each, then rules in `q6_seller_rfm.sql` | Seller | Sales up to 2018-08-31 | Ties can fall in neighboring quintiles |
