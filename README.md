# Liora DevOps Showcase

## 1. Architecture Overview
FastAPI microservice (`app/main.py`) with health (`/health`) and Prometheus metrics (`/metrics`) endpoints, unit tests (`tests/test_main.py`), multi-stage `Dockerfile`, Kustomize manifests (`k8s/base`, `k8s/overlays/dev`, `k8s/overlays/prod`), Terraform Kubernetes environment setup (`terraform/k8s_envs.tf`), and GitHub Actions CI/CD with Trivy vulnerability scanning.
## 2. Tech Stack
* **Application & Tests:** Python, FastAPI, Uvicorn, pytest, prometheus-fastapi-instrumentator
* **Container & Registry:** Docker (multi-stage build, non-root user), GitHub Container Registry (`ghcr.io`)
* **Orchestration & IaC:** Kubernetes (`k3s`), Kustomize (`dev` and `prod` overlays), Terraform
* **CI/CD & DevSecOps:** GitHub Actions, Trivy vulnerability scanner
* **Monitoring:** Prometheus and Grafana (`kube-prometheus-stack`)

## 3. Dev vs. Prod Environments
* **Development (`k8s/overlays/dev`):** Namespace `dev`, 1 replica, `APP_ENV=development`, dev environment config and secrets.
* **Production (`k8s/overlays/prod`):** Namespace `prod`, 2 replicas for high availability, `APP_ENV=production`, prod environment config and secrets.

## 4. Monitoring & Security
* Exposes `/health` for liveness probes and `/metrics` for Prometheus scraping and Grafana dashboards.
* Runs `pytest` and Trivy container scans on code pushes and enforces non-root container execution without hard-coded secrets.

## 5. Disaster Recovery Plan
* **Container / Pod Recovery:** Kubernetes liveness probes and ReplicaSets automatically restart failed pods and restore the desired replica count (`2` in `prod`).
* **Application Rollback:** Roll back a faulty deployment with `kubectl rollout undo deployment/showcase-app -n prod`.
* **Infrastructure & Data Recovery:** Recreate cluster resources via Terraform (`terraform apply`) and restore VM snapshots or backups from Proxmox storage (`local`).