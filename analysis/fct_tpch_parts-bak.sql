select
    suppliers.supplier_key,
    suppliers.nation_key,
    parts.part_key,
    concat(suppliers.supplier_key, parts.part_key) as part_supplier_sk,
    suppliers.nation_key,
    part_suppliers.available_quantity,
    part_suppliers.comment,
    suppliers.supplier_name,
    suppliers.supplier_address,
    suppliers.phone_number,
    suppliers.account_balance,
    parts.name as part_name,
    parts.manufacturer as part_manufacturer,
    parts.brand as part_brand,
    parts.type as part_type,
    parts.container as part_container,
    parts.retail_price,
    case
        when parts.type like '%BRASS' then 'brass'
        else type
    end as part_material,
    parts.comment as part_comment
from
    {{ ref('stg_tpch_suppliers') }} suppliers
    left join {{ ref('stg_tpch_part_suppliers') }} part_suppliers on suppliers.supplier_key = part_suppliers.supplier_key
    left join {{ ref('stg_tpch_parts') }} parts on parts.part_key = part_suppliers.part_key