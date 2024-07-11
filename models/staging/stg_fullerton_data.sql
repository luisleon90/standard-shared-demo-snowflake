SELECT 
    "CODE"
    , "FUND"
    , "PRICE"
    , "FROMDATE"
    , cast(load_ts AS timestamp) AS load_ts
FROM {{ ref('fullerton_fake_data') }}
UNION
SELECT
    "CODE"
    , "FUND"
    , "PRICE"
    , "FROMDATE"
    , cast(load_ts AS timestamp) AS load_ts
FROM {{ ref('fullerton_fake_delta') }}

