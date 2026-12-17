# Grafana alert rule "Server down"

Created in Grafana (Alerting > Alert rules > New alert rule).

| Setting | Value |
|---|---|
| Name | Server down |
| Data source | prometheus (http://localhost:9090) |
| Query A (Code mode) | `up{job="nodes"}` |
| Reduce | Last, on input A |
| Threshold (alert condition) | Is below `1` |
| Folder | OpenNebula |
| Evaluation group / interval | cluster / 10s |
| Pending period | 30s |
| Summary | `Server {{ $labels.host }} is down` |

A stopped server is detected in about 40 seconds (10 s evaluation + 30 s pending).
In the rule preview, the value 1 means "condition true", it is not the value of `up`.
Dashboard: "Node Exporter Full" (grafana.com ID 1860).
