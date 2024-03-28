select * from {{ ref('stg_tpch__customer') }}
order by c_acctbal
limit 100