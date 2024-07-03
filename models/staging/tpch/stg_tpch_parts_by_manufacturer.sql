{{
    config(
        materialized='table'
    )
}}


select
    null as manufacturer,
    count(part_key) as tatalproducedparts
from {{ ref('stg_tpch_parts') }}
group by manufacturer
