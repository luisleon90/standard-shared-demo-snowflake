with part_base as (
   select
       part_key,
       name,
       manufacturer,
       brand,
       size
   from {{ ref('stg_tpch_parts') }}
   where brand = 'Brand#13'
),

supplier_base as (
   select
       supplier_key,
       supplier_name,
       supplier_address
   from {{ ref('stg_tpch_suppliers') }}
)

select
   p.part_key,
   p.name as part_name,
   p.manufacturer as part_manufacturer,
   p.brand as part_brand,
   p.size as part_size,
   s.supplier_name as supplier_name,
   s.supplier_address as supplier_address
from part_base p
left join supplier_base s on p.part_key = s.supplier_key

