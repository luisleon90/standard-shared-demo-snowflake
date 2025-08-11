{{
    config(
        materialized="incremental",
        unique_key="id"
    )
}}

select
    *,
    -- Add multiple columns based on template logic
    {{ pivot_payment_method(["bank_transfer", "credit_card", "gift_card"]) }}

from {{ ref("bronze_payments") }}

{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where order_date > (select max(order_date) from {{ this }})
{% endif %}