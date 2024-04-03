{{
    config(
        materialized='table'
    )
}}

select market_segment, 
count(*) as cuenta_market 
from {{ ref('stg_tpch_customers') }}
group by market_segment