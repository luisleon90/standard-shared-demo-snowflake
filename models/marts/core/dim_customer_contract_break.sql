with dim_customer as (

    select
        *
    from
        {{ ref('dim_customers',v=3) }}

)

select
    customer_key
    , region
    , name
    , address
    , nation
    , phone_number
    , cast(account_balance as varchar) as account_balance
    , market_segment
    , lifetime_value
    , tier_name
    , is_high_value
    , is_mid_value
from
    dim_customer