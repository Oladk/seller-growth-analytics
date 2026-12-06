# Experiment brief: "first sale" onboarding call

Written before launch. Results will be read against this plan. Sizing and reasoning: [notebook 08](../notebooks/08_experiment_design.ipynb).

## 1. The change

- **What changes:** in the first 14 days after signature, a Seller Success manager calls the new seller and goes through a checklist: catalog live, photos, prices, shipping set up.
- **Who is in the test:** every seller who signs a contract during the test period.
- **Owner:** Seller Success, with Product.

## 2. Hypothesis

> If new sellers get a "first sale" call in their first 14 days, then the share who make a first sale within 30 days will go up by about 10 points (from 17% to 27%), because many signed sellers never finish setting up their store.

## 3. Metrics

| Role | Metric | Definition | Expected direction |
|---|---|---|---|
| Primary | Activation within 30 days | First valid sale no later than 30 days after signature ([KPI dictionary](kpi_dictionary.md)) | Up |
| Guardrail | Cancellation rate of the seller's first 10 orders | Canceled orders / orders | Must not go up |
| Guardrail | Seller Success hours per new seller | Logged call time | Within the budget agreed with Finance |
| Secondary | Activation within 60 days | As above, 60 days | Up |
| Secondary | GMV in the first 90 days | Sum of item price on valid orders | Up |

## 4. Design

| Item | Choice |
|---|---|
| Unit of randomization | Signed seller, assigned at signature |
| Split | 50/50, random, stratified by lead type (online, offline, industry) |
| Significance level | 5%, two-sided |
| Power | 80% |
| Baseline | 17.0% activation within 30 days (public order sample, to be recomputed on internal data) |
| Smallest effect worth acting on | +10 points |
| Sellers needed | 266 per group, 532 in total |
| Duration | About 4 months of contracts at about 130 a month, plus 30 days to observe the last sellers |

## 5. Decision rule (agreed before launch)

- **Roll out to all new sellers** if 30-day activation goes up and the 95% confidence interval of the difference is above 0, with guardrails within limits.
- **Roll out to offline and industry sellers only** if the overall result is not conclusive but these groups show a clear gain. This is a secondary reading and will be labeled as such.
- **Stop** if the cancellation guardrail gets worse.

## 6. Health checks while the test runs (no decision on these)

- Weekly sample ratio check on the assignment flag
- Share of sellers in the call group who were actually called within 14 days (if it is low, the test measures the offer of a call, not the call)
- No reading of the primary metric before the planned end date

## 7. Cost and value (for Finance)

The test gives two numbers: the extra activated sellers per 100 signed, and the GMV of an activated seller in their first 90 days. With the cost of a call (Seller Success time), this gives the break-even point before deciding on a rollout.

## 8. Sign-off

| Team | Name | Date |
|---|---|---|
| Seller Success | | |
| Product | | |
| Data | | |
| Finance | | |
