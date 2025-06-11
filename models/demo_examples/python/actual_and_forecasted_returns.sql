WITH agg_daily_returned_orders AS (
  SELECT
    *
  FROM {{ ref('agg_daily_returned_orders') }}
), forecast_daily_returns AS (
  SELECT
    *
  FROM {{ ref('forecast_daily_returns') }}
), formula_30ea AS (
  SELECT
    RELEVANT_DATE,
    RETURNED_ORDERS,
    FALSE AS IS_FORECAST,
    NULL AS LOWER_BOUND,
    NULL AS UPPER_BOUND
  FROM agg_daily_returned_orders
), filter_58cb AS (
  SELECT
    *
  FROM forecast_daily_returns
  WHERE
    RELEVANT_DATE > (
      SELECT
        MAX("DS")
      FROM AGG_DAILY_RETURNED_ORDERS
    )
), formula_2f53 AS (
  SELECT
    RETURNED_ORDERS,
    LOWER_BOUND,
    UPPER_BOUND,
    CAST(TO_TIMESTAMP_NTZ(CAST(ds AS VARCHAR)) AS DATE) AS RELEVANT_DATE,
    TRUE AS IS_FORECAST
  FROM filter_58cb
), union_1682 AS (
  SELECT
    *
  FROM formula_30ea
  UNION ALL
  SELECT
    *
  FROM formula_2f53
), actual_and_forecasted_returns AS (
  SELECT
    *
  FROM union_1682
)
SELECT
  *
FROM actual_and_forecasted_returns