select * from {{ ref('dim_customers', v=1) }}
where region = 'AMERICA'