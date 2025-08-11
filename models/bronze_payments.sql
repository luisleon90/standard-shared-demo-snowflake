select
id,
payment_method,
user_id as customer_id,
order_date,
status,
modified_utc,
{{ money_conversion("amount") }},
from {{ source('jaffle_shop', 'payments') }}