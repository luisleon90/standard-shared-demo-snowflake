{{
    config(
        materialized='table'
    )
}}

select distinct market_segment
from {{ ref('stg_tpch_customers') }}