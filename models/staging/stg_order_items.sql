/*
Staging: order items
    Grain: one row per line item per an order.
    Cleaning: trim text, cast quantity and price
    and add line_amount --> quantity x unit price.

Columns:
    item_id      line item unique ID
    order_id     order this line belongs to
    product_id   prdered product
    quantity     number of units
    unit_price   price per unit
    line_amount  quantity x unit_price
*/

create or replace view stg_order_items as
select
    trim(item_id)                                 as item_id,
    trim(order_id)                                as order_id,
    trim(product_id)                              as product_id,
    cast(quantity as integer)                     as quantity,
    cast(unit_price as decimal(12,2))             as unit_price,
    cast(quantity * unit_price as decimal(12,2))  as line_amount
from raw_order_items;