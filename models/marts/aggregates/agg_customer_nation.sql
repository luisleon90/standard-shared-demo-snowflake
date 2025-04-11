{{ config(
    materialized='view'
) }}

with customer as (
    select * from {{ ref("dim_customers", v=2)}}
), 

customer_aggregation as (
    select
        nation,
        count(*) as customer_count,
    from
        customer
    group by
        1
)

select
    *
from
    customer_aggregation