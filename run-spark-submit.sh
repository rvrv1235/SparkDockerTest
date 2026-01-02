#!/bin/bash

# Set variables for your Spark application
SPARK_APPLICATION_JAR_LOCATION="/opt/spark-apps/crimes-app.jar"
SPARK_APPLICATION_MAIN_CLASS="org.mvb.applications.CrimesApp"
SPARK_SUBMIT_ARGS="--conf spark.executor.extraJavaOptions='-Dconfig-path=/opt/spark-apps/dev/config.conf'"

# Run the spark-submit Docker container
docker run --network docker-spark-cluster_spark-network \
  -v /mnt/spark-apps:/opt/spark-apps \
  -v /mnt/spark-data:/opt/spark-data \
  --env SPARK_APPLICATION_JAR_LOCATION=$SPARK_APPLICATION_JAR_LOCATION \
  --env SPARK_APPLICATION_MAIN_CLASS=$SPARK_APPLICATION_MAIN_CLASS \
  --env SPARK_SUBMIT_ARGS=$SPARK_SUBMIT_ARGS \
  spark-submit:3.5.0
