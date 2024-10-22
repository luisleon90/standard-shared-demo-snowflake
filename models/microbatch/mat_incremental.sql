-- models/fact_order_items_incremental.sql

{{ config(
    materialized = 'incremental',
    unique_key='order_item_key',
    pre_hook="ALTER SESSION SET QUERY_TAG = 'bani_incremental';",
    post_hook="ALTER SESSION UNSET QUERY_TAG;",
    tags = ['finance']
) }}

select * from {{ ref('fct_order_items') }}
{% if is_incremental() %}
where order_date > (select max(order_date) from {{ this }})
{% endif %}
