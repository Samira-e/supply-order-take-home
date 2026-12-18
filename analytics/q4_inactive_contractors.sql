/*
    Question: Identify contractors who have not placed an order in the last 30 days but were active the previous month
    Last 30 days = 0 to 29 days ago
    Previous month = 30 to 59 days ago
    Only completed orders are counted
*/

with orders as (
    -- how many days since each completed order
    -- "today" = the last order date, because the sample data ends on 2024-06-30
    -- (in production with live data: current_date)
    select
        contractor_id,
        (select max(order_date) from fct_orders) - order_date as days_ago
    from fct_orders
    where status = 'completed'
),
active_previous_month as (
    -- active in the previous month (contractors that ordered 30 to 59 days ago)
    select distinct contractor_id
    from orders
    where days_ago between 30 and 59
),
active_last_30_days as (
    -- contractors that ordered in the last 30 days
    select distinct contractor_id
    from orders
    where days_ago < 30
)
-- active in the previous month, with no order in the last 30 days
select p.contractor_id
from active_previous_month as p
left join active_last_30_days as l
on p.contractor_id = l.contractor_id
where l.contractor_id is null;