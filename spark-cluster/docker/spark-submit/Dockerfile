FROM spark-base:latest

COPY spark-submit.sh /

ENV SPARK_MASTER_URL="spark://192.168.1.216:7077"
ENV SPARK_SUBMIT_ARGS=""
ENV SPARK_APPLICATION_ARGS ""
ENV SPARK_APPLICATION_JAR_LOCATION /opt/spark-apps/SparkTest-1.0-SNAPSHOT.jar
ENV SPARK_APPLICATION_MAIN_CLASS joins.BroadcastJoins


CMD ["/bin/bash", "/spark-submit.sh"]
