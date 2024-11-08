{{
    config(
        materialized='table'
    )
}}

select

    c_custkey as customer_key,
    c_name as full_name

from {{ source('tpch','customer') }}
