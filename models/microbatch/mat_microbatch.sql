-- models/fact_order_items_microbatch.sql

{{ config(
    materialized = 'incremental',
    incremental_strategy='microbatch',
    event_time='order_date',
    begin='2018-03-22',
    batch_size='day',
    pre_hook="ALTER SESSION SET QUERY_TAG = 'analyse_microbatch';",
    post_hook="ALTER SESSION UNSET QUERY_TAG;",
    lookback = 4,
) }}

select * from {{ ref('fct_order_items') }}

