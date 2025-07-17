with order_item as (
    select * from {{ ref('order_items') }}
),
part_supplier as (
    select * from {{ ref('part_suppliers') }}
),
final as (
    select 
        order_item.supplier_key,
        sum(order_item.net_item_sales_amount) as total_revenue
    from
        order_item
        inner join part_supplier
            on order_item.part_key = part_supplier.part_key and
                order_item.supplier_key = part_supplier.supplier_key
    group by
        order_item.supplier_key
)
select 
    final.supplier_key,
    dim_suppliers.supplier_name,
    final.total_revenue
from
    final
    inner join {{ ref('dim_suppliers') }} as dim_suppliers
        on final.supplier_key = dim_suppliers.supplier_key
order by
    total_revenue desc