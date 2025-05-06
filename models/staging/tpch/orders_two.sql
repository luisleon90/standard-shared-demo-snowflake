select 
        order_key,
        customer_key,
        status_code,
        total_price
from {{ ref('stg_tpch_orders') }}