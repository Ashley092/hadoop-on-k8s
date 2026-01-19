# hadoop-on-k8s
一个基于K8s的全分布式hadoop集群测试

## 2026.1.19 
纯Namenode&Datanode提交. 目前问题是：为了节点亲和性选择配置{ range }而导致statefulset的多命名减少了灵活性，还不如使用Deployment，反而使statefulset起不到“模板”的作用。目前希望解决的在于如何令statefulset能够根据用户的配置选择节点，而不用强行重新命名，这一切都和HostPath+NodeSelector的决策有关，但是不这么做就会导致由于Pod调度漂移而产生的数据丢失问题。架构需要改进！

## 2026.1.20
其实根本不需要强制绑定datanode-x和pv-y的映射，datanode-x其实是无状态的,datanode-0和datanode-1在逻辑上完全等价。如果我希望保证数据都正常存在，只需要保证所有存有数据的PV都有datanode绑定即可，因为数据实际上存储在PV内部，通过HDFS的VERSION文件和块ID来区分，因此只需要SUM(COUNT(datanode))>=SUM(COUNT(PV))即可。

暂时还是要改成Local PV

目前修改一下架构可以是这样的：在每个节点上配置对应的目录结构，让kubelet自行选择PV的调度，最后datanode绑定通过PVC对应的PV即可。这还比较利于故障恢复。

顺利解决上述问题，成功启动！在配置时要注意不同版本的镜像内部的启动位置！建议先使用
'kubectl run debug-hadoop --image=registry.higgus17.cloud/hadoop/hadoop3.4.2:v1 --rm -it -- /bin/bash'
启动镜像检查一下！
namenode, datanode已就绪，数据已经有了基础的可用性保障！奖励自己一杯DQ ^_^