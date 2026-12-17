/*
Mart: dim_contractors
    Grain: one row per contractor account
    Purpose: to see contractor's details:
            company name, region, plan type and signup date.
            Reports use it to answer questions like
            "How much did contractors in each region spend?"

Columns:
    contractor_id    contractor account unique ID (primary key)
    contractor_name  company name
    region           sales region
    plan_type        subscription plan: starter / professional / enterprise
    signup_date      date the account was created
*/

create or replace table dim_contractors as
select
    contractor_id,
    contractor_name,
    region,
    plan_type,
    signup_date
from stg_contractors;