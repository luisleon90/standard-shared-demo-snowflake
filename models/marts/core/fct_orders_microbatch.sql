{{ config(
    materialized='incremental',
    incremental_strategy='microbatch',
    event_time='order_time',
    begin='2024-10-01',
    lookback=3,
    batch_size='day'
) }}

select * from {{ ref('fct_orders') }}