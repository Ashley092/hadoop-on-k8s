#!/bin/bash


HOSTS=("k8s-10-0-12-13" "k8s-10-0-12-14" "k8s-10-0-12-10" "k8s-10-0-12-7")

BASE_DIR="/opt/bigdata/servers/hadoop"

# 注意，数据目录是从0开始编号的，这里的NUM是数量，因此NN_NUM表示编号最大值
NN_NUM=0
DN_NUM=2

LOGS_DIR="$BASE_DIR/logs"
TEMP_DIR="/tmp/hadoop-*"


# 移除所有原始数据目录
for host in "${HOSTS[@]}"; do
    ssh "$host" "
        rm -rf $BASE_DIR/nn* 2>/dev/null || true
        rm -rf $BASE_DIR/dn* 2>/dev/null || true
        echo '数据目录已清理。 - Host: $host'
    "
done


# 先删除Pod
helm uninstall hadoop -n hadoop
kubectl delete pods -l app.kubernetes.io/name=hadoop -n hadoop
echo "Hadoop集群已卸载。"

# 清理PVC
kubectl delete pvc -l app.kubernetes.io/name=hadoop -n hadoop
echo "PVC已清理。"

# 清理PV
kubectl delete pv -l app.kubernetes.io/name=hadoop -n hadoop
echo "PV已清理。"

