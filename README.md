# Supply orders data pipeline

A small data pipeline for contractor purchase orders.
It cleans the data, builds reporting tables, checks data quality,
answers SaaS questions, prepares churn features, and sets up AWS with Terraform.

## Project structure

    data/        the 3 source CSV files
    models/      SQL models: raw → staging → marts
    tests/       data quality checks
    analytics/   SaaS metric queries
    ml/          churn feature table
    terraform/   AWS setup (see terraform/README.md)

## How to run

The SQL runs locally with DuckDB (`brew install duckdb`).
In production, these models would run in dbt on Redshift.

Build all tables (from the project folder):

    for f in models/raw/*.sql models/staging/*.sql models/marts/*.sql ml/*.sql; do
      duckdb supply_orders.duckdb < "$f"
    done

Run a test or a query:

    duckdb supply_orders.duckdb < tests/test_fct_orders_not_null.sql

## Part 1: Data modeling

- raw: the CSV files, loaded as they are
- staging: cleaned data (trimmed text, lowercase values, correct types, clear names)
- marts:
  - fct_orders: one row per order
  - dim_contractors: one row per contractor
  - mart_contractor_metrics: one row per contractor, with total orders, total spend, average order value and average days between orders

Decisions:
- Only completed orders count. Cancelled orders are not real spending.
- All 20 contractors are kept, even those with no orders (shown as 0).

## Part 2: Terraform

See terraform/README.md.

## Part 3: Data quality

Each test lists the bad rows. Empty result = pass.

|           Test                            |                    Result                         |
|-------------------------------------------|---------------------------------------------------|
| No empty required fields in orders        | pass                                              |
| Every order has a known contractor        | pass                                              |
| Order total = sum of its line items       | 67 of 68 orders don't match (higher and lower).<br>Maybe tax, shipping or discounts.<br>To confirm with the business. |
| No sudden spike in a contractor's orders  | pass                                              |

## Part 4: SaaS metrics

The sample data ends on 2024-06-30, so "today" = that date. With live data, use current_date.

- MRR: plan prices are not in the data, so MRR = completed order revenue per month. It grew from about $109K in January to $207K in June.
- Average order value by region: Southwest is highest, Northeast is lowest.
- Retention: a contractor is retained if they order again within 30, 60 or 90 days of their first order. Most enterprise and professional contractors come back after about a month. C020 ordered for the first time on June 12, so there is not enough data to measure them yet.
- Inactive contractors: C010 ordered in May but not in June.

## Part 5: Churn features

ml/contractor_churn_features.sql: one row per contractor per day (snapshot_date).

|             Feature               |                     Why                   |
|-----------------------------------|-------------------------------------------|
| plan_type                         | different plans may churn differently     |
| region                            | buying habits differ by region            |
| tenure_days                       | newer contractors churn more often        |
| days_since_last_order             | a long gap is the clearest sign of churn  |
| total_orders                      | how active the contractor is              |
| total_spend                       | how much they use the platform            |
| avg_order_value                   | the size of a typical order               |

- Churn label: no completed order in the 60 days after snapshot_date.
- SageMaker: saved as Parquet in S3, one folder per day. Feature Store ID = contractor_id, event time = snapshot_date.
- Keeping it fresh: rebuilt every day after the tests pass, using only data up to snapshot_date.