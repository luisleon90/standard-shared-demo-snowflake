{{ config(
    materialized='dynamic_table',
    snowflake_warehouse='TRANSFORMING',
    target_lag='downstream'
) }}

with 

source as (

    select * from {{ source('nrt', 'stream_transactions') }}

),

renamed as (

    select
        transaction_id,
        customer_id,
        transaction_timestamp,
        amount,
        product_category

    from source

)

select * from renamed


