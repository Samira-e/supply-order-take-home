/*
    Question: what is the 30/60/90 day retention rate for contractors by plan type?
    Start = each contractor's first completed order.
    Retained at 30 days = placed another completed order within 30 days of the first (Same for 60/90 days)
*/

with orders as (
    -- add each contractor first order date to every order
    select
        contractor_id,
        order_date,
        min(order_date) over (partition by contractor_id) as first_order_date
    from fct_orders
    where status = 'completed'
),

retention as (
    -- for each contractor --> did they order again within 30/60/90 days? (1 = yes, 0 = no)
    select
        contractor_id,
        max(
            case
                when order_date > first_order_date
                    and order_date <= first_order_date + 30
                then 1.0
                else 0.0
            end
        ) as retained_30,
        max(
            case
                when order_date > first_order_date
                    and order_date <= first_order_date + 60
                then 1.0
                else 0.0
            end
        ) as retained_60,
        max(
            case
                when order_date > first_order_date
                    and order_date <= first_order_date + 90
                then 1.0
                else 0.0
            end
        ) as retained_90
    from orders
    group by contractor_id
)

select
    dc.plan_type,
    round(avg(r.retained_30) * 100, 1) as retention_30_pct,
    round(avg(r.retained_60) * 100, 1) as retention_60_pct,
    round(avg(r.retained_90) * 100, 1) as retention_90_pct
from retention r
join dim_contractors dc
    on r.contractor_id = dc.contractor_id
group by dc.plan_type
order by dc.plan_type;