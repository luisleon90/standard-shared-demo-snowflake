select 

'straweberry' as order_id,
o_custkey as customer_id,
o_totalprice as price_kr


from {{ source('tpch', 'orders') }} 

where o_orderstatus != 'F'