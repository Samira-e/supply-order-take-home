/*
Staging: orders
    Grain: one row per purchase order.
    Cleaning: trim and lowercase text, cast dates and money
    and rename columns to clear names.

Columns:
    order_id       purchase order unique ID
    contractor_id  contractor that placed the order
    ordered_at     date/time that order was created
    order_date     date that order was created --> daily/monthly reporting
    status         order status: completed / cancelled
    total_amount   total amount order recorded by the platform
*/

create or replace view stg_orders as
select
    trim(order_id)                       as order_id,
    trim(contractor_id)                  as contractor_id,
    cast(created_at as timestamp)        as ordered_at,
    cast(created_at as date)             as order_date,
    lower(trim(status))                  as status,
    cast(total_amount as decimal(12,2))  as total_amount
from raw_orders;