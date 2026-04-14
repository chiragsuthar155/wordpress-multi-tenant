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

                          ┌──────────────────────┐
                          │      End Users       │
                          │  (Browser / Client)  │
                          └─────────┬────────────┘
                                    │
                                    ▼
                          ┌──────────────────────┐
                          │        Nginx         │
                          │   Reverse Proxy LB   │
                          └─────────┬────────────┘
                ┌───────────────────┼───────────────────┐
                │                   │                   │
                ▼                   ▼                   ▼
      ┌────────────────┐  ┌────────────────┐  ┌────────────────┐
      │  Tenant 1      │  │  Tenant 2      │  │  Tenant N      │
      │ WordPress App  │  │ WordPress App  │  │ WordPress App  │
      └───────┬────────┘  └───────┬────────┘  └───────┬────────┘
              │                   │                   │
              ▼                   ▼                   ▼
      ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
      │ MariaDB DB1  │    │ MariaDB DB2  │    │ MariaDB DBN  │
      └──────────────┘    └──────────────┘    └──────────────┘

              │
              ▼
   ┌──────────────────────────────┐
   │ Persistent Storage (Volumes) │
   │ - Uploads                    │
   │ - WP Content                 │
   └──────────────────────────────┘

              │
              ▼
   ┌──────────────────────────────┐
   │     Observability Stack      │
   │                              │
   │  Prometheus  → Metrics       │
   │  Grafana     → Dashboards    │
   │  (Optional Loki → Logs)      │
   └──────────────────────────────┘

              │
              ▼
   ┌──────────────────────────────┐
   │        CI/CD Pipeline        │
   │      (GitHub Actions)        │
   │ - Linting                    │
   │ - Security Checks            │
   │ - Build Artifacts            │
   │ - Versioning & Rollback      │
   └──────────────────────────────┘

---

## 📊 Monitoring

Grafana: http://localhost:3000  
Prometheus: http://localhost:9090  

---

## 🔁 Rollback

unzip theme-v1.0.zip -d wp-content/themes/
