
def model(dbt, session):
    dbt.config(
        # can be serverless or cluster
        submission_method="cluster",
        materialized = "table"
    )

    upstream_model = dbt.ref("fct_orders")

    # something simple
    final_df = upstream_model.select("*")

    return final_df

