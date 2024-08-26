select
    priority_code,
    count(*) as totalorders,
    sum(return_count)
from {{ ref('fct_orders') }}
group by priority_code
