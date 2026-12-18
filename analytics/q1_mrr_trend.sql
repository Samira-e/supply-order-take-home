/*
    Question: what is the MRR (monthly recurring revenue) trend over the last 6 months?
    We know each contractor's plan, but not the plan's price.
    So MRR here = total of completed orders per month.
    Last 6 months = the 6 months up to the latest order in the data.
*/

select
    date_trunc('month', order_date) as order_month,
    sum(total_amount) as mrr
from fct_orders
where status = 'completed' 
    and 
    date_trunc('month', order_date) >=
    date_trunc('month', (select max(order_date) from fct_orders)) - interval '5 months'
group by date_trunc('month', order_date)
order by order_month;