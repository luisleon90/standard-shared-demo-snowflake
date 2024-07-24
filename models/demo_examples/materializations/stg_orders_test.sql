{{
    config(        
        pre_hook="set drop_date='2018-01-07'",
        materialized='incremental',
        post_hook="delete from {{this}} where date < $drop_date"
    )
}}

select * from {{ ref('raw_orders') }}

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where modified_at >= (select max(modified_at) from {{ this }}) 
{% endif %}


-- {% set payment_methods = ["bank_transfer", "credit_card", "gift_card"] %}

-- pre_hook="truncate table if exists {{this}}",