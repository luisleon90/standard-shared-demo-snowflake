select *
from {{ ref('dim_customers') }}
where region in {{ var('emea_region') }}
