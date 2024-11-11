-- models/daily_sales_by_category.sql
{{ config(
    materialized='dynamic_table',
    snowflake_warehouse='TRANSFORMING',
    target_lag='1 minute'
) }}


SELECT
    DATE_TRUNC('day', transaction_timestamp) AS transaction_date,
    product_category,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_sales
FROM {{ ref('stg_nrt__stream_transactions') }}
GROUP BY 1, 2