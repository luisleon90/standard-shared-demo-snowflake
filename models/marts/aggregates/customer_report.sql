{{
    config(
        materialized='table',
        transient = false
    )
}}

select * from {{ ref('dim_customers') }}