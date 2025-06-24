WITH actual_and_forecasted_returns AS (
  /* Actual and forecasted returned orders; forecast generated using Prophet predictive model */
  SELECT
    *
  FROM {{ ref('analytics', 'actual_and_forecasted_returns') }}
), aggregate_1 AS (
  SELECT
    SUM(RETURNED_ORDERS) AS sum__returns
  FROM actual_and_forecasted_returns
), untitled_sql AS (
  SELECT
    *
  FROM aggregate_1
)
SELECT
  *
FROM untitled_sql