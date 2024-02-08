{{
    config(
        materialized='incremental',
        unique_key='id'
    )
}}

select * {{ ref('dim_suppliers') }}
limit 100