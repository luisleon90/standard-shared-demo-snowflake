-- models/fact_order_items_microbatch.sql

{{ config(
    materialized = 'incremental',
    incremental_strategy='microbatch',
    event_time='order_date',
    begin='2018-03-22',
    batch_size='day',
    lookback = 4,
) }}

select * from {{ ref('fct_order_items') }}

