{{
    config(
        materialized='incremental',
        unique_key='customer_key'
    )
}}
select * from {{ ref('dim_customers') }}
