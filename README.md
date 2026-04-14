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

## 🏗️ Architecture Diagram

```text
                          +----------------------+
                          |      End Users       |
                          |  (Browser / Client)  |
                          +----------+-----------+
                                     |
                                     v
                          +----------------------+
                          |        Nginx         |
                          |   Reverse Proxy LB   |
                          +----------+-----------+
                                     |
          +--------------------------+--------------------------+
          |                                                     |
          v                                                     v
  +-------------------+                                 +-------------------+
  |   Tenant 1        |                                 |   Tenant 2        |
  |  WordPress App    |                                 |  WordPress App    |
  +---------+---------+                                 +---------+---------+
            |                                                     |
            v                                                     v
     +-------------+                                       +-------------+
     | MariaDB DB1 |                                       | MariaDB DB2 |
     +-------------+                                       +-------------+

          |                                                     |
          +--------------------------+--------------------------+
                                     |
                                     v
                   +--------------------------------------+
                   |     Persistent Storage (Volumes)     |
                   |  - uploads                           |
                   |  - wp-content                        |
                   +----------------+---------------------+
                                    |
                                    v
                   +--------------------------------------+
                   |       Observability Stack            |
                   |  Prometheus  -> Metrics              |
                   |  Grafana     -> Dashboards           |
                   +----------------+---------------------+
                                    |
                                    v
                   +--------------------------------------+
                   |        CI/CD Pipeline                |
                   |        (GitHub Actions)              |
                   |  - Linting                          |
                   |  - Security Checks                  |
                   |  - Build Artifacts                  |
                   |  - Versioning & Rollback            |
                   +--------------------------------------+
```
   
---

## 📊 Monitoring

Grafana: http://localhost:3000  
Prometheus: http://localhost:9090  

---

## 🔁 Rollback

unzip theme-v1.0.zip -d wp-content/themes/
