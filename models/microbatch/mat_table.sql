{{ config(
    materialized = 'table',
    pre_hook="ALTER SESSION SET QUERY_TAG = 'table';",
    post_hook="ALTER SESSION UNSET QUERY_TAG;",
) }}

select * from {{ ref('fct_order_items') }}
