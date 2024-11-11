{{
    config(
        materialized='table'
    )
}}

with customers as (
    select * from {{ ref('stg_tpch_customers') }}

)

select *
from customers
order by account_balance desc
