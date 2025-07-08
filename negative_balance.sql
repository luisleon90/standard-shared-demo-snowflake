select 
    customer_key,
    name,
    account_balance,
    case when account_balance < 0 then 'Y' else 'N' end as has_negative_balance
from 
    {{ ref('dim_customers') }}
where 
    account_balance < 0
order by 
    customer_key