/*
Mart: fct_orders
    Grain: one row per purchase order
    Purpose: the main orders table for reporting
    It shows the amount on each order and how many items it had.
        1. For each line item -> multiply quantity x unit_price.
        2. Add these up to get one total per order
        3. Then check whether it matches the order's total_amount.

Columns:
    order_id           purchase order unique ID (primary key)
    contractor_id      contractor who placed the order (links to dim_contractors)
    ordered_at         date and time the order was created
    order_date         date the order was created
    status             order status: completed / cancelled
    is_completed       true -> if status is completed
    total_amount       order total as recorded by the platform
    item_count         number of line items on the order
    total_quantity     total units across all line items
    line_items_total   sum of quantity x unit_price across line items
    amount_difference  total_amount minus line_items_total
*/

create or replace table fct_orders as
with order_lines as (
    -- one row per order: totals from its line items
    select
        order_id,
        count(*)          as item_count,
        sum(quantity)     as total_quantity,
        sum(line_amount)  as line_items_total
    from stg_order_items
    group by order_id
)

select
    o.order_id,
    o.contractor_id,
    o.ordered_at,
    o.order_date,
    o.status,
    o.status = 'completed' as is_completed,
    o.total_amount,
    ol.item_count,
    ol.total_quantity,
    ol.line_items_total,
    o.total_amount - ol.line_items_total  as amount_difference
from stg_orders o
left join order_lines ol
    on o.order_id = ol.order_id;