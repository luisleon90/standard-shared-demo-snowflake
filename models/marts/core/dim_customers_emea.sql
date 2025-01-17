with cte_customers as (
    select * from {{ ref('stg_tpch_customers') }}
),

cte_nation as (
    select * from {{ ref('stg_tpch_nations') }}
),

cte_region as (
    select * from {{ ref('stg_tpch_regions') }}
),

cte_final as (
    select
        c.*,
        n.name as nation_name,
        r.name as region_name
    from
        cte_customers as c
        inner join
            cte_nation as n
            on c.nation_key = n.nation_key
        inner join
            cte_region as r
            using (region_key)
)

select *
from cte_final
where region_name in {{ var('emea_region') }}
