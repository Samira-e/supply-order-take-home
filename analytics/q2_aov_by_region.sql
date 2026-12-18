/*
    Question: which regions have the highest average order value?
    Average order value (AOV) = average total_amount per order
    Only completed orders are counted.
*/

select
    dc.region,
    round(avg(fo.total_amount), 2) as avg_order_value
from fct_orders fo
join dim_contractors dc
on fo.contractor_id = dc.contractor_id
where fo.status = 'completed'
group by dc.region
order by avg_order_value desc;