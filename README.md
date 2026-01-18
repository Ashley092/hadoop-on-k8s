# hadoop-on-k8s
一个基于K8s的全分布式hadoop集群测试

## 2026.1.19 
纯Namenode&Datanode提交. 目前问题是：为了节点亲和性选择配置{ range }而导致statefulset的多命名减少了灵活性，还不如使用Deployment，反而使statefulset起不到“模板”的作用。目前希望解决的在于如何令statefulset能够根据用户的配置选择节点，而不用强行重新命名，这一切都和HostPath+NodeSelector的决策有关，但是不这么做就会导致由于Pod调度漂移而产生的数据丢失问题。架构需要改进！