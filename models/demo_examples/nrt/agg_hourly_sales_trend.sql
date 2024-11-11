{{ config(
    materialized='dynamic_table',
    snowflake_warehouse='TRANSFORMING',
    target_lag='1 minute'
) }}

SELECT
    DATE_TRUNC('hour', transaction_timestamp) AS transaction_hour,
    SUM(amount) AS total_sales
FROM {{ ref('stg_nrt__stream_transactions') }}
GROUP BY 1