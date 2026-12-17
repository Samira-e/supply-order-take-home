/*
Mart: mart_contractor_metrics
    Grain: one row per contractor. all 20(even ones with no orders)
    Purpose: a summary of how much each contractor buys and how often.
        . Only completed orders are counted (Cancelled orders are not included)
        . Contractors with no orders show -> 0.

Columns:
    contractor_id            contractor account unique ID (primary key)
    contractor_name          company name
    region                   sales region
    plan_type                subscription plan: starter / professional / enterprise
    total_orders             number of completed orders
    total_spend              total_amount of all completed orders added together
    avg_order_value          total_spend / total_orders
    active_months            number of months with at least one order
    orders_per_active_month  total_orders / active_months (order frequency)
    first_order_date         date of the first completed order
    last_order_date          date of the most recent completed order
*/

create or replace table mart_contractor_metrics as
with completed_orders as (
    -- keep only completed orders (cancelled orders are not real spending)
    select
        contractor_id,
        order_date,
        total_amount
    from fct_orders
    where status = 'completed'
),
order_summary as (
    -- one row per contractor: totals from their completed orders
    select
        contractor_id,
        count(*) as total_orders,
        sum(total_amount) as total_spend,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from completed_orders
    group by contractor_id
)
select
    dc.contractor_id,
    dc.contractor_name,
    dc.region,
    dc.plan_type,
    coalesce(os.total_orders, 0) as total_orders,
    coalesce(os.total_spend, 0) as total_spend,
    round(os.total_spend / os.total_orders, 2) as avg_order_value,
    round(datediff('day', os.first_order_date, os.last_order_date) * 1.0
          / nullif(os.total_orders - 1, 0), 1) as avg_days_between_orders,
    os.first_order_date,
    os.last_order_date
from dim_contractors as dc
left join order_summary as os
on dc.contractor_id = os.contractor_id;