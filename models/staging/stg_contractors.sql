/*
Staging: contractors
    Grain: one row per contractor account.
    Cleaning: trim and lowercase text, cast the date
    and rename columns to clear names.

Columns:
    contractor_id    contractor account unique ID
    contractor_name  company name
    region           sales region 
    plan_type        subscription plan: starter/ professional / enterprise
    signup_date      date the account was created
*/

create or replace view stg_contractors as
select
    trim(contractor_id)       as contractor_id,
    trim(name)                as contractor_name,
    trim(region)              as region,
    lower(trim(plan_type))    as plan_type,
    cast(created_at as date)  as signup_date
from raw_contractors;