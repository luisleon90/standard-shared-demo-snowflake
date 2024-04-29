{{
    config(
        materialized='dynamic_table',
        target_lag = '1 minute',
        snowflake_warehouse = 'transforming'
    )
}}

select 
    count(*) as order_count
from {{ ref('raw_orders') }}