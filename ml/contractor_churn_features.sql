/*
    Feature table: contractor_churn_features
        Grain: one row per contractor per day (snapshot_date = the day the features were calculated)
        Purpose: features to train a churn prediction model
        Today = the last order date (the sample data ends on 2024-06-30).

    Columns:
        contractor_id          contractor account unique ID
        snapshot_date          the day the features were calculated
        plan_type              subscription plan: starter/professional/enterprise
        region                 sales region
        tenure_days            days since the contractor signed up
        days_since_last_order  days since their last completed order
        total_orders           number of completed orders
        total_spend            total_amount of all completed orders
        avg_order_value        total_spend / total_orders
*/
create or replace table contractor_churn_features as
with contractors as (
    -- contractors details/ metrics, with today date
    select
        mcm.contractor_id,
        mcm.plan_type,
        mcm.region,
        dc.signup_date,
        mcm.last_order_date,
        mcm.total_orders,
        mcm.total_spend,
        mcm.avg_order_value,
        (select max(order_date) from fct_orders) as snapshot_date
    from mart_contractor_metrics as mcm
    join dim_contractors as dc
    on mcm.contractor_id = dc.contractor_id
)

select
    contractor_id,
    snapshot_date,
    plan_type,
    region,
    snapshot_date - signup_date as tenure_days,
    snapshot_date - last_order_date  as days_since_last_order,
    total_orders,
    total_spend,
    avg_order_value
from contractors;