select
    c_custkey as id,
    c_name as name
from {{ source('tpch', 'customer') }}
