# Stakeholder briefs

One short section per team: what matters to them, what we found, what we recommend and what we need from them. Figures come from the notebooks; each section links to the detail.

## Leadership

- **What matters:** growth of GMV and active sellers, and where to put the next effort.
- **Findings:** 13.45M BRL of GMV over 20 months, flat in 2018 at 0.84M to 0.99M BRL a month. Only 17.0% of signed sellers sell within 30 days. The top 10% of sellers make 67.4% of GMV.
- **Recommendation:** make "activated sellers" a company KPI next to "signed sellers", and fund the onboarding test in [notebook 08](../notebooks/08_experiment_design.ipynb).
- **What we need:** a decision on the test (about 4 months, one Seller Success owner).

## Growth / Marketing

- **What matters:** which channels bring sellers who sign and then sell.
- **Findings:** search and direct traffic convert at 14% to 15%; social at 6.3% and email at 4.0%. Paid search sellers activate more than organic search sellers (55.5% vs 39.9% within 90 days, p = 0.004), although both convert to contracts at the same rate.
- **Recommendation:** judge channels on activated sellers, not on contracts. Fix origin tracking: 23% of 2018 contracts have an unknown origin.
- **What we need:** cost per channel, to compare cost per activated seller. Details: [notebook 02](../notebooks/02_acquisition_funnel.ipynb), [notebook 03](../notebooks/03_seller_activation.ipynb).

## Sales

- **What matters:** contracts closed and time to close.
- **Findings:** 13.0% of 2018 leads sign, in a median of 12 days. Among reps with at least 20 observed contracts, 29% to 53% of their sellers sell within 90 days; part of this gap is noise.
- **Recommendation:** add an activation target next to the signature target.
- **What we need:** lead assignment to reps before signature, to measure win rates. Details: [notebook 02](../notebooks/02_acquisition_funnel.ipynb).

## Seller Success

- **What matters:** getting new sellers to their first sale, and keeping good sellers.
- **Findings:** median 44 days from contract to first sale. Offline sellers activate at 26.5% within 90 days, online_big sellers at 63.0%. 499 "At risk" sellers used to sell regularly and stopped about 7 months ago; they made 12.5% of GMV.
- **Recommendation:** a "first sale" call in the first 14 days (tested first, see notebook 08), and a call campaign on the "At risk" list, largest GMV first.
- **What we need:** an owner for each list and the outcome of each call logged in the CRM. Details: [notebook 03](../notebooks/03_seller_activation.ipynb), [notebook 07](../notebooks/07_seller_segmentation.ipynb).

## Product

- **What matters:** what blocks sellers between signature and first sale.
- **Findings:** after the first sale, retention is stable (58.8% active in month 1, 45.3% in month 6). The drop happens before the first sale. Buyer repeat purchase is 3.04%.
- **Recommendation:** focus on the path to the first sale, and instrument it (see the [tracking plan](tracking_plan.md)).
- **What we need:** the setup events (store created, first product published) logged with the seller id. Details: [notebook 04](../notebooks/04_retention_cohorts.ipynb).

## Logistics and Operations

- **What matters:** delivering on the promised date.
- **Findings:** late deliveries stay between 1% and 8% in most months, but reached 12.4% in November 2017, 14.1% in February 2018 and 19.0% in March 2018. By state, from about 4% to 5% (SP, PR, MG) to 12% to 14% (CE, BA, RJ).
- **Recommendation:** plan capacity for peaks, and set the promised date by destination state.
- **What we need:** carrier and warehouse data, to explain the peaks. Details: [notebook 06](../notebooks/06_customer_experience.ipynb).

## Customer Service

- **What matters:** bad reviews and the contacts they create.
- **Findings:** 9.2% of on-time orders get a 1 or 2 star review; from 4 days late it is 67.7% to 80.2%.
- **Recommendation:** contact the customer before an order is 4 days late.
- **What we need:** contact reasons from the ticketing tool, to link contacts to delays. Details: [notebook 06](../notebooks/06_customer_experience.ipynb).

## Finance and Payments

- **What matters:** revenue that reconciles, and how fast sellers get paid.
- **Findings:** 75.5% of orders are paid by card (68% of them in installments), 19.9% by boleto, approved after a median of 29 hours. 250 orders do not reconcile, mostly card orders paid more than their value.
- **Recommendation:** report boleto approval delay and unpaid boletos monthly, and track the top 1% share of GMV (25.8%) as a risk KPI.
- **What we need:** confirmation of installment fees, and commission and refund data to move from GMV to net revenue. Details: [notebook 05](../notebooks/05_revenue_and_payments.ipynb), [notebook 01](../notebooks/01_data_reliability.ipynb).

## Data Engineering

- **What matters:** reliable tables and clear definitions.
- **Findings:** all blocking checks pass. Open issues: timestamps where shipping comes before payment approval (1,359 orders), unreconciled payments, missing lead origins.
- **Recommendation:** keep the checks in the load, and add the assignment flag and setup events needed for the first test.
- **What we need:** owners for the open items in the [data issues log](data_issues_log.md). Details: [notebook 01](../notebooks/01_data_reliability.ipynb).
