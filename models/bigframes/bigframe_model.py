# from bigframes.ml.cluster import KMeans
# import bigframes.pandas as bpd

# def model(dbt, session):
#     # or as of this week you can also use bigframe!!
#     dbt.config(submission_method="bigframes")
#     bdf = dbt.ref("fct_orders") 

#     # Create the KMeans model
#     cluster_model = KMeans(n_clusters=10)
#     cluster_model.fit(bdf["net_item_sales_amount"], bdf["clerk_name"])

#     # Predict using the model
#     result = cluster_model.predict(bdf)
#     # Score the model
#     score = cluster_model.score(bdf)
#     return bdf

def model(dbt, session):
    dbt.config(
        # can be serverless or cluster
        submission_method="bigframes",
        materialized = "table"
    )

    upstream_model = dbt.ref("fct_orders")

    # something simple
    final_df = upstream_model.select("*")

    return final_df