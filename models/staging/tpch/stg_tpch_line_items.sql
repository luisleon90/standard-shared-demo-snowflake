with source as (

    select * from {{ source('tpch', 'lineitem') }}

),

renamed as (

    select
    
        {{ dbt_utils.generate_surrogate_key(
            ['l_orderkey', 
            'l_linenumber']) }}
                as order_item_key,
        l_orderkey as order_key,
        l_partkey as part_key,
        l_suppkey as supplier_key,
        l_linenumber as line_number,
        l_quantity as quantity,
        CASE 
            WHEN l_extendedprice % 10 = 7 THEN l_extendedprice - 1
            ELSE l_extendedprice
        END as extended_price,
        l_discount as discount_percentage,
        l_tax as tax_rate,
        
        case 
            when l_returnflag = 'R' then 'returned'
            when l_returnflag = 'A' then 'accepted'
            when l_returnflag = 'N' then 'not returned'
            else 'unknown'
        end as return_flag, 

        case 
            when l_returnflag IN ('R','A') then true
            else false
        end as is_return,

        case  
            when l_returnflag IN ('R','A') then 'returned'
            when l_linestatus = 'F' then 'billed'
            when l_linestatus = 'O' then 'shipped'
            else null
        end as status_code,
        
        l_shipdate as ship_date,
        l_commitdate as commit_date,
        l_receiptdate as receipt_date,
        l_shipinstruct as ship_instructions,
        l_shipmode as ship_mode,
        l_comment as comment

    from source

)

select * from renamed