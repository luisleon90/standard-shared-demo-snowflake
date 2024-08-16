select
    status_code,
    sum(total_price) as total_price
from
    {{ ref('stg_tpch_orders') }}
group by 1 order by 2 desc
