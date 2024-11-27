with stg_customers as (
    select * from {{ ref('stg_tpch_customers') }}
),
stg_nations as (
    select * from {{ ref('stg_tpch_nations') }}
)

select 
    stg_nations.name
    , count(distinct customer_key) as unique_customers
from stg_customers
left join stg_nations
on stg_customers.nation_key = stg_nations.nation_key
group by 1

