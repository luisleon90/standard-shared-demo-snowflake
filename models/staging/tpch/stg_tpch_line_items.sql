WITH lineitem AS (
  SELECT
    *
  FROM {{ source('tpch_now', 'lineitem') }}
), formula_1 AS (
  SELECT
    *,
    {{ dbt_utils.generate_surrogate_key(
                ['l_orderkey', 
                'l_linenumber']) }} AS ORDER_ITEM_KEY,
    CASE
      WHEN L_RETURNFLAG IN ('R')
      THEN 'returned'
      WHEN L_RETURNFLAG IN ('A')
      THEN 'accepted'
      ELSE 'unknown'
    END AS RETURN_FLAG,
    CASE WHEN RETURN_FLAG = 'accepted' THEN FALSE ELSE TRUE END AS IS_RETURN,
    CASE L_LINESTATUS
      WHEN 'P'
      THEN 'returned'
      WHEN 'F'
      THEN 'billed'
      WHEN 'O'
      THEN 'shipped'
      ELSE NULL
    END AS STATUS_CODE
  FROM lineitem
), rename_1 AS (
  SELECT
    ORDER_ITEM_KEY,
    L_ORDERKEY AS ORDER_KEY,
    L_PARTKEY AS PART_KEY,
    L_SUPPKEY AS SUPPLIER_KEY,
    L_LINENUMBER AS LINE_NUMBER,
    L_QUANTITY AS QUANTITY,
    L_EXTENDEDPRICE AS EXTENDED_PRICE,
    L_DISCOUNT AS DISCOUNT_PERCENTAGE,
    L_TAX AS TAX_RATE,
    RETURN_FLAG,
    IS_RETURN,
    STATUS_CODE,
    L_SHIPDATE AS SHIP_DATE,
    L_COMMITDATE AS COMMIT_DATE,
    L_RECEIPTDATE AS RECEIPT_DATE,
    L_SHIPINSTRUCT AS SHIP_INSTRUCTIONS,
    L_SHIPMODE AS SHIP_MODE,
    L_COMMENT AS COMMENT
  FROM formula_1
), filter AS (
  SELECT
    *
  FROM rename_1
  WHERE
    RETURN_FLAG <> 'unknown'
), stg_tpch_line_items AS (
  SELECT
    *
  FROM filter
)
SELECT
  *
FROM stg_tpch_line_items