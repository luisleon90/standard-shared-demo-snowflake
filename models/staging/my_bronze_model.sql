{{
    config(
        materialized='ephemeral'
    )
}}


Select * 
-- light transformations
from {{ source('tpch', 'nation') }}