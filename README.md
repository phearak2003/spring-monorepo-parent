# 🧩 Spring Monorepo Parent

This repository acts as the **parent / orchestrator** for all microservices in the Spring Boot ecosystem.

It does **not** contain business logic itself.
Instead, it helps you:

* Clone all microservices
* Build them together
* Run them locally using Docker
* Manage shared dependencies

---

## 📁 Repository Structure

```
spring-monorepo-parent/
├── build-mono.sh                # Clone all microservices
├── pom.xml                      # Parent Maven configuration
├── docker-compose.yml           # Run all services together
├── services/                    # All microservices live here
│   ├── auth-service/
│   └── user-service/
├── common/                      # Shared libraries (DTOs, utils)
└── README.md
```

---

## 🧠 Architecture Overview

```
                ┌────────────────────────┐
                │ spring-monorepo-parent │
                └───────────┬────────────┘
                            │
         ┌──────────────────┴──────────────────┐
         │                                     │
┌────────────────────┐           ┌────────────────────┐
│    auth-service    │           │    user-service    │
└──────────┬─────────┘           └──────────┬─────────┘
           │                                │
           └───────────────┬────────────────┘
                           │
                 ┌────────────────────┐
                 │      common        │
                 └────────────────────┘
```

---

## 🧱 Repositories Used

| Repository                     | Description                 |
| ------------------------------ | --------------------------- |
| `spring-monorepo-parent`       | Orchestrates build & Docker |
| `common`                       | Shared DTOs, utils, configs |
| `auth-service`                 | Authentication service      |
| `user-service`                 | User management service     |

---

## 🚀 Getting Started

### 1️⃣ Clone all repositories

```bash
chmod +x build-mono.sh
./build-mono.sh
```

This will create:

```
spring-monorepo-parent/
common/
services/
  ├── auth-service/
  └── user-service/
```

---

## 🏗️ Build Everything (Maven)

From the parent directory:

```bash
mvn clean install
```

This will:

* Build shared `common` module
* Build all microservices
* Resolve inter-module dependencies

---

## 🐳 Run All Services (Docker)

```bash
docker compose up --build
```

Example ports:

| Service      | Port |
| ------------ | ---- |
| Auth Service | 8080 |
| User Service | 8081 |

---

## 🔍 API Access

After startup:

* Auth Service
  [http://localhost:8080/swagger-ui/index.html](http://localhost:8080/swagger-ui/index.html)

* User Service
  [http://localhost:8081/swagger-ui/index.html](http://localhost:8081/swagger-ui/index.html)

---

## 🧪 Local Development

Run a single service:

```bash
cd services/auth-service
mvn spring-boot:run
```

---

## ➕ Adding a New Microservice

1. Create a new repository:

   ```
   <service-name>
   ```

2. Add it to `build-mono.sh`:

   ```bash
   SERVICES+=("new-service")
   ```

3. Add module reference in parent `pom.xml`:

   ```xml
   <module>../services/new-service</module>
   ```

4. Rebuild:

   ```bash
   mvn clean install
   ```

---

## 🧠 Best Practices

* Keep services **independent**
* Share logic only through `common`
* Avoid circular dependencies
* Use semantic versioning
* Prefer REST or messaging between services

---

## 📌 Requirements

* Java 21+
* Maven 3.9+
* Docker & Docker Compose
* Git

---

## 🚀 Future Improvements

* CI/CD (GitHub Actions)
* Kubernetes manifests
* API Gateway
* Centralized config (Spring Cloud Config)
* Observability (Prometheus + Grafana)

---

## 👤 Maintainer

**Phearak**
GitHub: [https://github.com/phearak2003](https://github.com/phearak2003)