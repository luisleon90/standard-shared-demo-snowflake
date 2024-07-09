select "ID",
  "NAME",
  "AGE",
  "CITY",
  cast(LOAD_TIMESTAMP as timestamp) as LOAD_TIMESTAMP
  FROM {{ ref('fullerton_fake_data') }}