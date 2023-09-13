
with dim_customers as (
    select * from {{ ref('dim_customers') }}
),
final as (
    select region, sum(account_balance) as total_account_balance from dim_customers group by 1
)

select * from final 
