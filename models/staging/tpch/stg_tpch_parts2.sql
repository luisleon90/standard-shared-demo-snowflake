{{
    config(
        materialized='table'
    )
}}

select * 
from {{ source('tpch', 'part') }}