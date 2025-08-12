
with
    customer_base as (
        select *
        ,{{ dbt_utils.generate_surrogate_key(["customer_id"]) }} as dim_customer_key
        from {{ ref("silver_customers") }}
    ),

    aggregates as (
        select
            customer_id,
            sum(case when status = 'completed' then amount else 0 end) as ltv
        from {{ ref("silver_payments") }}
        group by 1
    )
SELECT customer_base.* 
,aggregates.ltv
FROM customer_base
INNER JOIN aggregates
ON customer_base.customer_id = aggregates.customer_id