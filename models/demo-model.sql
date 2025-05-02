select
   "PART_KEY",
  "MANUFACTURER",
  "NAME",
  "TYPE",
  "SIZE",
  "CONTAINER",
  "RETAIL_PRICE"
from {{ ref('dim_parts') }}