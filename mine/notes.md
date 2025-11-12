## 目的
1. 没有PRIMARY
2. 多个PRIMARY/脑裂

## 代码
collector/perf_schema_replication_group_members.go

### insight
更改me2e里的vmrule

## 全部离线
mysql_perf_schema_replication_group_member_info{ job="mcamel-common-kpanda-mgr-instances",}
```cgo
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.1.117:9104", job="mcamel-common-kpanda-mgr-instances", member_communication_stack="MySQL", member_host="mcamel-common-kpanda-mgr-0.mcamel-common-kpanda-mgr-instances.default.svc.cluster.local", member_id="8e080b5b-e5e5-11ef-b755-62cdc79cf5ce", member_port="3306", member_state="OFFLINE", namespace="default", pod="mcamel-common-kpanda-mgr-0", service="mcamel-common-kpanda-mgr-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.3.51:9104", job="mcamel-common-kpanda-mgr-instances", member_communication_stack="MySQL", member_host="mcamel-common-kpanda-mgr-1.mcamel-common-kpanda-mgr-instances.default.svc.cluster.local", member_id="8e1b4e00-e5e5-11ef-8d5a-c2ad994eea49", member_port="3306", member_state="OFFLINE", namespace="default", pod="mcamel-common-kpanda-mgr-1", service="mcamel-common-kpanda-mgr-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.4.33:9104", job="mcamel-common-kpanda-mgr-instances", member_communication_stack="MySQL", member_host="mcamel-common-kpanda-mgr-2.mcamel-common-kpanda-mgr-instances.default.svc.cluster.local", member_id="8e5094aa-e5e5-11ef-abc9-1a111012e7b2", member_port="3306", member_state="OFFLINE", namespace="default", pod="mcamel-common-kpanda-mgr-2", service="mcamel-common-kpanda-mgr-instances"}
	1
```

### 如果用下面的查询
mysql_perf_schema_replication_group_member_info{ job="mcamel-common-kpanda-mgr-instances", member_state="PRIMARY"}
就是空
sql语句的输出
```sql
mysql> SELECT * FROM performance_schema.replication_group_members\G
*************************** 1. row ***************************
              CHANNEL_NAME: group_replication_applier
                 MEMBER_ID: 8e1b4e00-e5e5-11ef-8d5a-c2ad994eea49
               MEMBER_HOST: mcamel-common-kpanda-mgr-1.mcamel-common-kpanda-mgr-instances.default.svc.cluster.local
               MEMBER_PORT: 3306
              MEMBER_STATE: OFFLINE
               MEMBER_ROLE:
            MEMBER_VERSION:
MEMBER_COMMUNICATION_STACK: MySQL
1 row in set (0.00 sec)
```
正常的sql
```sql
mysql> SELECT * FROM performance_schema.replication_group_members\G
*************************** 1. row ***************************
              CHANNEL_NAME: group_replication_applier
                 MEMBER_ID: 7669df86-e5e5-11ef-9785-26237683e391
               MEMBER_HOST: mcamel-common-mgr-cluster-2.mcamel-common-mgr-cluster-instances.default.svc.cluster.local
               MEMBER_PORT: 3306
              MEMBER_STATE: ONLINE
               MEMBER_ROLE: PRIMARY
            MEMBER_VERSION: 8.0.37
MEMBER_COMMUNICATION_STACK: MySQL
*************************** 2. row ***************************
              CHANNEL_NAME: group_replication_applier
                 MEMBER_ID: 76b113e2-e5e5-11ef-acd2-220edf4bdf5f
               MEMBER_HOST: mcamel-common-mgr-cluster-1.mcamel-common-mgr-cluster-instances.default.svc.cluster.local
               MEMBER_PORT: 3306
              MEMBER_STATE: ONLINE
               MEMBER_ROLE: SECONDARY
            MEMBER_VERSION: 8.0.37
MEMBER_COMMUNICATION_STACK: MySQL
*************************** 3. row ***************************
              CHANNEL_NAME: group_replication_applier
                 MEMBER_ID: 76e7fd35-e5e5-11ef-b540-aa8fc9b06e30
               MEMBER_HOST: mcamel-common-mgr-cluster-0.mcamel-common-mgr-cluster-instances.default.svc.cluster.local
               MEMBER_PORT: 3306
              MEMBER_STATE: ONLINE
               MEMBER_ROLE: SECONDARY
            MEMBER_VERSION: 8.0.37
MEMBER_COMMUNICATION_STACK: MySQL
3 rows in set (0.00 sec)
```
## 全部在线
mysql_perf_schema_replication_group_member_info{ job="mcamel-common-mgr-cluster-instances",}
每个MySQL的节点都会拿到3行
3个节点就是9行
```cgo
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.1.111:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-0.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76e7fd35-e5e5-11ef-b540-aa8fc9b06e30", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-0", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.1.111:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-1.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76b113e2-e5e5-11ef-acd2-220edf4bdf5f", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-0", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.1.111:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-2.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="7669df86-e5e5-11ef-9785-26237683e391", member_port="3306", member_role="PRIMARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-0", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.3.50:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-0.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76e7fd35-e5e5-11ef-b540-aa8fc9b06e30", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-2", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.3.50:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-1.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76b113e2-e5e5-11ef-acd2-220edf4bdf5f", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-2", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.3.50:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-2.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="7669df86-e5e5-11ef-9785-26237683e391", member_port="3306", member_role="PRIMARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-2", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.4.34:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-0.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76e7fd35-e5e5-11ef-b540-aa8fc9b06e30", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-1", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.4.34:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-1.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="76b113e2-e5e5-11ef-acd2-220edf4bdf5f", member_port="3306", member_role="SECONDARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-1", service="mcamel-common-mgr-cluster-instances"}
	1
mysql_perf_schema_replication_group_member_info{channel_name="group_replication_applier", container="metrics", endpoint="metrics", instance="10.244.4.34:9104", job="mcamel-common-mgr-cluster-instances", member_communication_stack="MySQL", member_host="mcamel-common-mgr-cluster-2.mcamel-common-mgr-cluster-instances.default.svc.cluster.local", member_id="7669df86-e5e5-11ef-9785-26237683e391", member_port="3306", member_role="PRIMARY", member_state="ONLINE", member_version="8.0.37", namespace="default", pod="mcamel-common-mgr-cluster-1", service="mcamel-common-mgr-cluster-instances"}
	1
```

### 只拿PRIMARY
mysql_perf_schema_replication_group_member_info{ job="mcamel-common-mgr-cluster-instances",member_role="PRIMARY", member_state="ONLINE"}

absent(mysql_perf_schema_replication_group_member_info{ job="mcamel-common-kpanda-mgr-instances",member_role="PRIMARY", member_state="ONLINE"})

![img.png](img.png)