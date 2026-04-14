# RUNBOOK

## Site Down
docker ps
docker logs nginx

Fix:
docker-compose restart

---

## DB Issue
docker logs db1

Fix:
restart DB container

---

## High Latency
Check Grafana

Fix:
restart services
