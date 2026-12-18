/*  Raw layer
    Loads all 3 files exactly as they are in the source.
    Note: DuckDB automatically detects the column types, which works for this clean data.
    Note: with real world files, I would add all_varchar = true to load every column as text.
*/

create or replace table raw_contractors as
select * 
from read_csv('data/contractors.csv');

create or replace table raw_orders as
select * 
from read_csv('data/orders.csv');

create or replace table raw_order_items as
select *
from read_csv('data/order_items.csv');