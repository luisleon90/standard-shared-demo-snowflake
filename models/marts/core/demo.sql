{{
    config(
        materialized='view'
    )
}}

select * from {{ ref('dim_customers', v=2) }}

where region = 'EUROPE'