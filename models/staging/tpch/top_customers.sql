select * 
from {{ ref('stg_tpch__customer') }}
order by account_balance
limit 100