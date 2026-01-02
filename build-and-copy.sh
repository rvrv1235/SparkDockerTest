#!/bin/bash
mvn clean package
cp target/*.jar spark-cluster/apps/
