{{ config(materialized="view") }}

select
    randstr(12, random()) as order_id,
    1 as customer_id,
    'cancelled' as status,
    cast('2018-01-01' as date) as order_date,
    current_timestamp as modified_at

union select
    randstr(12, random()) as order_id,
    1 as customer_id,
    'completed' as status,
    cast('2018-01-02' as date) as order_date,
    current_timestamp as modified_at
