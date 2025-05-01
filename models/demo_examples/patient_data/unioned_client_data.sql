SELECT *
FROM {{ dbt_utils.union_relations(
    relations=[
        ref('stg_client1'),
        ref('stg_client2'),
        ref('stg_client3'),
         ref('stg_client4')
    ]
) }}
