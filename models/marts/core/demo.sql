{{
    config(
        materialized='table'
    )
}}

select * from {{ref('dim_customers', v=2)}}
where region = 'AMERICA'