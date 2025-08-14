select 
    market_segment,
    region,
    sum(lifetime_value) as total_lifetime_value
from 
    {{ ref('dim_customers') }}
group by 
    market_segment,
    region
order by 
    market_segment,
    region