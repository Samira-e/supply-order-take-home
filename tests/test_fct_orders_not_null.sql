/*
    Test: fct_orders has no empty required fields
    Required fields: order_id, contractor_id, order_date, status, total_amount
    The query lists orders with an empty required field.
    Empty result = pass.
*/

select
    order_id,
    contractor_id,
    order_date,
    status,
    total_amount
from fct_orders
where order_id is null
   or contractor_id is null
   or order_date is null
   or status is null
   or total_amount is null;