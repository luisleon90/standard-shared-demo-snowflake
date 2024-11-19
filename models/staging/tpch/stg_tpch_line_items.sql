WITH source AS (

    SELECT * FROM {{ source('tpch_now', 'lineitem') }}

)

, renamed AS (

    SELECT

        {{ dbt_utils.generate_surrogate_key(
            ['l_orderkey', 
            'l_linenumber']) }}
            AS order_item_key
        , l_orderkey AS order_key
        , l_partkey AS part_key
        , l_suppkey AS supplier_key
        , l_linenumber AS line_number
        , l_quantity AS quantity
        , l_extendedprice AS extended_price
        , l_discount AS discount_percentage
        , l_tax AS tax_rate

        , CASE
            WHEN l_returnflag IN ('R') THEN 'returned'
            WHEN l_returnflag IN ('A', 'N') THEN 'accepted'
            ELSE 'unknown'
        END AS return_flag

        , NOT coalesce (return_flag = 'accepted', FALSE) AS is_return

        , CASE l_linestatus
            WHEN 'P' THEN 'returned'
            WHEN 'F' THEN 'billed'
            WHEN 'O' THEN 'shipped'
        END AS status_code

        , l_shipdate AS ship_date
        , l_commitdate AS commit_date
        , l_receiptdate AS receipt_date
        , l_shipinstruct AS ship_instructions
        , l_shipmode AS ship_mode
        , l_comment AS comment

    FROM source

)

SELECT * FROM renamed
