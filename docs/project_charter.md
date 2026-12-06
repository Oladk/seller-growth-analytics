# Project charter: seller growth analytics

## Context

A Brazilian marketplace connects small sellers with buyers across the country. Sellers are acquired through a marketing funnel: a seller fills a form on a landing page, a sales development rep qualifies the lead, a sales rep closes the contract. After signature, the seller has to publish products and start selling.

Leadership wants reliable KPIs and clear answers on four things: where good sellers come from, whether signed sellers actually sell, how money flows through the platform, and what hurts the buyer experience.

## Questions

| # | Question | Main readers | Notebook |
|---|---|---|---|
| Q0 | Can we trust the numbers? | Data Engineering, Finance | 01 |
| Q1 | Which channels bring sellers who sign? | Growth / Marketing, Sales | 02 |
| Q2 | Do signed sellers actually sell, and how fast? | Seller Success, Product, Growth | 03 |
| Q3 | Do sellers and buyers come back? | Product, Leadership | 04 |
| Q4 | How do GMV, baskets and payments evolve? | Finance and Payments, Leadership | 05 |
| Q5 | What do late deliveries cost? | Logistics and Operations, Customer Service, Product | 06 |
| Q6 | Which sellers should Seller Success call first? | Seller Success, Growth / CRM | 07 |
| Q7 | What should we test first? | Product, Seller Success, Data Engineering, Finance | 08 |

## Scope

- **In:** orders, items, payments, reviews, customers, sellers and products (public Olist e-commerce export), and the marketing funnel (leads and closed deals).
- **Out:** costs (marketing spend, commissions, logistics costs), refunds and chargebacks, web or app events. None of these are in the data.
- **Analysis window:** full months from January 2017 to August 2018. Observation date for censored metrics: 31 August 2018.

## Deliverables

- SQL warehouse (raw, staging, marts), with quality checks that run on every load
- 8 notebooks, one per question, each ending with actions for named teams
- KPI dictionary, data issues log, stakeholder briefs, decision memo in French
- Experiment brief and tracking plan for the first test
- Seller action list (CSV) for Seller Success, produced by notebook 07

## Working rules

- One definition per KPI, written in the [KPI dictionary](kpi_dictionary.md) before it is used.
- Every data issue that changes a number goes into the [data issues log](data_issues_log.md), with its rule and owner.
- A result is called significant only with a test and a p-value below 0.05. Associations are not presented as causes.
- Every rate says what it is computed on (its denominator) and over which period.
