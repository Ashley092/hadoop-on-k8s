#!/bin/bash

HOSTS=("k8s-10-0-12-13" "k8s-10-0-12-14" "k8s-10-0-12-10" "k8s-10-0-12-7")

BASE_DIR="/opt/bigdata/servers/hadoop"

# 注意，数据目录是从0开始编号的，这里的NUM是数量，因此NN_NUM表示编号最大值
NN_NUM=0
DN_NUM=3

LOGS_DIR="$BASE_DIR/logs"
TEMP_DIR="/tmp/hadoop-*"

HDFS_USER_ID="1000"
HDFS_GROUP_ID="100"

# 重建所有原始数据目录
for host in "${HOSTS[@]}"; do
    ssh "$host" "
        for i in \$(seq 0 $NN_NUM); do
            mkdir -p $BASE_DIR/nn/data/pv\$i
        done

        for i in \$(seq 0 $DN_NUM); do
            mkdir -p $BASE_DIR/dn/data/pv\$i
        done

        sudo chown -R $HDFS_USER_ID:$HDFS_GROUP_ID /opt/bigdata/servers/hadoop/
        sudo chmod -R 755 /opt/bigdata/servers/hadoop/
        
        echo '数据目录已重建。 - Host: $(hostname)'
    "
done

helm install hadoop ./ -n hadoop --create-namespace
