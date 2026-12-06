# Tracking plan: from signature to first sale

Today we only see two points of the seller journey: the contract and the first sale. Between them, 56% of signed sellers have no sale after 90 days, and we cannot see why. These events show where they get stuck. They are also needed to read the onboarding test in the [experiment brief](experiment_brief.md).

## Events

| Event | When it fires | Properties | Used for |
|---|---|---|---|
| `contract_signed` | The contract is marked won in the CRM | seller_id, sr_id, lead_type, business_segment, origin, signed_at | Start of every activation window |
| `experiment_assigned` | At signature, during a test | seller_id, experiment_id, variant, assigned_at | Test analysis, sample ratio check |
| `onboarding_call_done` | Seller Success logs the call | seller_id, called_at, duration_min, checklist_items_done | Test guardrail and compliance |
| `store_created` | The seller completes the store profile | seller_id, created_at | Funnel step 1 |
| `first_product_published` | First product goes live | seller_id, product_id, category, published_at | Funnel step 2 |
| `shipping_configured` | Shipping options saved | seller_id, carrier, configured_at | Funnel step 3 |
| `first_order_received` | First order with an item from this seller | seller_id, order_id, received_at | Activation (already computable today) |
| `payment_approved` / `payment_failed` | Payment status changes | order_id, payment_type, installments, status, reason, at | Payment success rate by method |
| `seller_payout_sent` | Money is sent to the seller | seller_id, amount, currency, sent_at | Time to get paid, a key driver of seller trust |

## Rules

- One `seller_id` everywhere, the same as in the orders data.
- Timestamps in UTC, with the time zone stated in the data catalog (see DI-05 in the [data issues log](data_issues_log.md)).
- Each event is tested on a test seller before launch, and its daily volume is monitored.

## What this unlocks

| Question | Today | With these events |
|---|---|---|
| Where do signed sellers stop? | Unknown | Share reaching each step, and time between steps |
| Did the onboarding call work? | Only the final result | Which step the call improves |
| Which payment methods fail? | Not visible | Failure rate and reason by method |
