with supplier_aggregates as (
    select
        supplier_key,
        sum(account_balance) as total_account_balance
    from
        {{ ref('dim_suppliers') }}
    group by
        1
)

select
    supplier_key,
    total_account_balance,
    case 
        when total_account_balance > 3000 then true
        else false
    end as is_high_balance
from
    supplier_aggregates