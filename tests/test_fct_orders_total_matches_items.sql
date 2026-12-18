/*
    Test: total_amount should equal the sum of the orders line items
    The query lists orders where they don't match.
    Empty result = pass.
*/

select
    order_id,
    total_amount,
    line_items_total,
    amount_difference
from fct_orders
where amount_difference <> 0;