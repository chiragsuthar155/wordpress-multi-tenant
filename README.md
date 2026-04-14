# WordPress Multi-Tenant Platform

## 🚀 One Command Start
make up

---

## 🌐 Setup

Add to /etc/hosts:
127.0.0.1 tenant1.local tenant2.local

Access:
http://tenant1.local
http://tenant2.local

---

## 🧑‍💻 Add New Tenant

./scripts/create-tenant.sh tenant3

---

## 🏗️ Architecture

Browser → Nginx → WordPress → MariaDB

Observability:
Prometheus + Grafana

---

## 📊 Monitoring

Grafana: http://localhost:3000  
Prometheus: http://localhost:9090  

---

## 🔁 Rollback

unzip theme-v1.0.zip -d wp-content/themes/
