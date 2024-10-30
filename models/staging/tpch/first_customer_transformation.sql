{{
    config(
        materialized='table'
    )
}}

select
    c_custkey as kundnummer,
    c_name as namn,
    c_address as address
from {{ source('tpch', 'customer') }}
