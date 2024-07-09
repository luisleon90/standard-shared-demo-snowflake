select 
    "CODE",
  "FUND",
  "PRICE",
  "FROMDATE",
  cast(LOAD_TS as timestamp) as LOAD_TS
  FROM {{ ref('fullerton_fake_data') }}
  union 
  select 
    "CODE",
  "FUND",
  "PRICE",
  "FROMDATE",
  cast(LOAD_TS as timestamp) as LOAD_TS
  FROM {{ ref('fullerton_fake_delta') }}
