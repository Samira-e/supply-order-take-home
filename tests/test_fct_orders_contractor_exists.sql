/*
    Test: every order in fct_orders belongs to a contractor in dim_contractors
    The query lists orders whose contractor is not in dim_contractors.
    Empty result = pass.
*/

select
    o.order_id,
    o.contractor_id
from fct_orders o
left join dim_contractors d
on o.contractor_id = d.contractor_id
where d.contractor_id is null;