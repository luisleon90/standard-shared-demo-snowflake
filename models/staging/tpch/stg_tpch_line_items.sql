WITH lineitem AS (
  SELECT
    *
  FROM {{ source('tpch_now', 'lineitem') }}
), formula_c995 AS (
  SELECT
    ORDER_KEY,
    PART_KEY,
    SUPPLIER_KEY,
    LINE_NUMBER,
    QUANTITY,
    EXTENDED_PRICE,
    DISCOUNT_PERCENTAGE,
    TAX_RATE,
    SHIP_DATE,
    COMMIT_DATE,
    RECEIPT_DATE,
    SHIP_INSTRUCTIONS,
    SHIP_MODE,
    COMMENT,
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
), stg_tpch_line_items AS (
  SELECT
    *
  FROM formula_c995
)
SELECT
  *
FROM stg_tpch_line_items