{{
    config(
        materialized='incremental'
    )
}}

SELECT 
current_date as run_date,
DATEADD(year, 1, TO_DATE(SELECT MAX(value) FROM {{this}}))  as value,