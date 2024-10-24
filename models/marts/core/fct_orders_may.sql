select 
    *
from
{{ ref('fct_orders') }}
where order_date >= '2018-05-01'
and order_date < '2018-06-01'