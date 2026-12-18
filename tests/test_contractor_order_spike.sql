/*
    Test: flag contractors with a sudden spike in order volume
    Spike = a month with more than double the contractor's average number of orders per month.
    The query lists those contractor-months.
    Empty result = pass.
*/

with monthly_orders as (
    -- number of orders per contractor per month
    select
        contractor_id,
        date_trunc('month', order_date) as order_month,
        count(*) as orders_in_month
    from fct_orders
    group by contractor_id, date_trunc('month', order_date)
),
usual_orders as (
    -- each contractor's average orders per month
    select
        contractor_id,
        avg(orders_in_month) as avg_orders_per_month
    from monthly_orders
    group by contractor_id
)

select
    mo.contractor_id,
    mo.order_month,
    mo.orders_in_month,
    uo.avg_orders_per_month
from monthly_orders mo
join usual_orders uo
on mo.contractor_id = uo.contractor_id
where mo.orders_in_month > 2 * uo.avg_orders_per_month;