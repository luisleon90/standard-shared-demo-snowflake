{{
    config(
        materialized='table'
    )
}}

select * from {{ ref('dim_well_snapshot') }}
