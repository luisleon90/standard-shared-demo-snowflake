{{
    config(
        materialized='dynamic_table',
        target_lag = '1 minute',
        snowflake_warehouse = 'transforming',
        on_configuration_change="apply"
    )
}}

select 
    count(*) as order_count
from {{ ref('raw_orders') }}