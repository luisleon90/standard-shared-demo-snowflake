{{ config(severity="warn") }}

SELECT
  id,
  SUM(amount) AS total_payment_amount,
  COUNT(*) AS payments,
  COUNT(DISTINCT id) AS unique_payments,

  CASE
    WHEN total_payment_amount > 3000 THEN 'High total amount'
    WHEN payments <> unique_payments THEN 'Duplicate payment IDs'
  END AS error_reason

FROM {{ ref('silver_payments') }}
WHERE status = 'completed'
GROUP BY 1
HAVING error_reason IS NOT NULL