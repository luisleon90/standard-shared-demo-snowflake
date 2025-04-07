
def model(dbt, session):
    dbt.config(
        submission_method="cluster",
        materialized = "table"
    )

    upstream_model = dbt.ref("fct_orders")

    final_df = upstream_model.select("*")

    return final_df

    