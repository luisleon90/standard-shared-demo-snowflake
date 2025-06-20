select 
    nation,
    count(*) as negative_balance_count,
    sum(account_balance) as total_negative_balance
from 
    {{ ref('dim_customers') }}
where 
    account_balance < 0
 group by 
    nation
order by 
    total_negative_balance desc