# Data issues log

Every known issue, its size, what it changes and who owns the fix. The blocking checks in `sql/checks/data_quality_checks.sql` stop the pipeline; the issues below are known and handled by a rule.

| ID | Issue | Size | Impact on results | Rule applied | Owner | Status |
|---|---|---|---|---|---|---|
| DI-01 | Paid amount differs from items + freight by more than 1 BRL | 250 orders (0.25%), 239 by credit card, mostly overpaid (median +7.41 BRL on cards) | Revenue would differ depending on the source used | GMV uses item price. Payments are used only for the payment mix | Finance and Payments: confirm whether the gap is installment interest and who keeps it | Open |
| DI-02 | Orders with no item | 775, mostly `unavailable` or `canceled` | Would add empty orders to order counts | Excluded through the valid-order flag | Data Engineering | Handled |
| DI-03 | Several reviews for one order | 551 extra rows | Would double count some reviews | Keep the latest answer per order | Data Engineering | Handled |
| DI-04 | Payment type `not_defined` | 3 rows, value 0 | None | Excluded | Data Engineering | Handled |
| DI-05 | Order handed to the carrier before payment approval | 1,359 orders | Approval and shipping times can be negative for these orders | Kept. Not used for any KPI except approval time, where it has no effect | Data Engineering: check time zones and the source of each timestamp | Open |
| DI-06 | `customer_id` is created again at every order | All orders | Counting on it shows 0 repeat buyers instead of 3.04% | Customers counted on `customer_unique_id` | Data Engineering: document the key in the data catalog | Handled |
| DI-07 | Contracts are only recorded from December 2017 | Earliest `won_date` 2017-12-05; 2017 leads show 0.8% to 5.5% conversion | 2017 conversion looks artificially low | Channel conversion measured on leads first contacted from January 2018 | Sales Ops: confirm when contract logging started | Handled |
| DI-08 | Orders are a public sample of the marketplace | Only 380 of the 842 signed sellers appear in the orders | Activation and repeat rates are floors | Rates labeled as "observed in the public order sample" | Data Engineering: rerun on the full internal data | Known limit |
| DI-09 | Data stops after August 2018, very few orders before 2017 | 349 orders outside the window | Partial months would distort trends | Analysis window January 2017 to August 2018 in `staging.params` | Data | Handled |
| DI-10 | Leads with no origin | 60 leads; 23% of 2018 contracts have origin `unknown` | Channel results miss part of the contracts | Grouped with `unknown`, shown as its own line | Growth / Marketing: fix UTM tracking on landing pages | Open |
| DI-11 | Delivered orders with no delivery date | 8 orders | None (too few) | Excluded from delivery metrics | Logistics and Operations | Handled |
| DI-12 | Orders with no payment record | 4 orders | None (too few) | Kept in order counts, no payment mix | Finance and Payments | Handled |

## Censoring rule (not an error, but a common source of wrong numbers)

A seller who signed on 20 August 2018 cannot be judged on "first sale within 30 days": the data ends 11 days later. Activation within N days only counts sellers whose full N-day window is in the data (`window_N_observed` in `marts.fct_seller_funnel`). Without this rule, the 30-day activation rate would be biased downward by every recent contract.
