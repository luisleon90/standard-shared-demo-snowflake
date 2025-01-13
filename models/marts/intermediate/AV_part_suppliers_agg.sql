select
    part_name,
    SUM(retail_price) as total_retail_price
from {{ ref('part_suppliers') }}
group by part_name
