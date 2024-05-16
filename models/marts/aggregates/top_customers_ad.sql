

select * 
from {{ ref('dim_customers', v=1) }}
order by account_balance desc
limit 100 