{{
    config(
        materialized='table'
    )
}}

select
    manufacturer,
    count(*) as totalparts
from {{ ref('stg_tpch_parts') }} group by manufacturer
