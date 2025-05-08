{{
    config(
        materialized='table'
    )
}}

with dim_parts as (
    select * from {{ ref('dim_parts') }}
)

select
    name as product_name
from dim_parts