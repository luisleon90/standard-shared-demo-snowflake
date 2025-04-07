def model(dbt, session):
   dbt.config(submission_method="bigframes")
   bdf = dbt.ref("my_sql_model") 

   # Create the KMeans model
    cluster_model = KMeans(n_clusters=10)
    cluster_model.fit(bdf["culmen_length_mm"], bdf["sex"])

    # Predict using the model
    result = cluster_model.predict(bdf)
    # Score the model
    score = cluster_model.score(bdf)
   return bdf

   