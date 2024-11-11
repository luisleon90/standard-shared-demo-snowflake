{{ config(
    materialized='dynamic_table',
    snowflake_warehouse='TRANSFORMING',
    target_lag='1 minute'
) }}


SELECT
    customer_id,
    product_category,
    COUNT(transaction_id) AS purchase_count,
    SUM(amount) AS total_spent
FROM {{ ref('stg_nrt__stream_transactions') }}
GROUP BY 1, 2