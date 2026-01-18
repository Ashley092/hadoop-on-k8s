#!/bin/bash

HOSTS=("k8s-10-0-12-13" "k8s-10-0-12-14" "k8s-10-0-12-10" "k8s-10-0-12-7")

BASE_DIR="/opt/bigdata/servers/hadoop"

# 注意，数据目录是从0开始编号的，这里的NUM是数量，因此NN_NUM表示编号最大值
NN_NUM=0
DN_NUM=3

LOGS_DIR="$BASE_DIR/logs"
TEMP_DIR="/tmp/hadoop-*"

HDFS_USER_ID="10000"
HDFS_GROUP_ID="10000"

# 重建所有原始数据目录
for host in "${HOSTS[@]}"; do
    for i in $(seq 0 $NN_NUM); do
        ssh "$host" "mkdir -p $BASE_DIR/nn/data/data$i || true; chown -R $HDFS_USER_ID:$HDFS_GROUP_ID $BASE_DIR/nn/data/data$i; chmod -R 755 $BASE_DIR/nn/data/data$i"

    done

    for i in $(seq 0 $DN_NUM); do
        ssh "$host" "mkdir -p $BASE_DIR/dn/data/data$i || true; chown -R $HDFS_USER_ID:$HDFS_GROUP_ID $BASE_DIR/dn/data/data$i; chmod -R 755 $BASE_DIR/dn/data/data$i"
    done
    echo "数据目录已重建。 - Host: $host"
done