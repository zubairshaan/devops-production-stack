# DevOps Production Stack — Junior DevOps Portfolio Project

A production-style DevOps learning project by **Mohammed Zubair Abdul Sattar** (Riyadh).
Built to practice the full junior DevOps workflow: containerise an app, reverse-proxy it,
run it with Docker Compose, add health checks and monitoring, automate checks with
GitHub Actions CI, provision a cloud server with Terraform, and configure it with Ansible.

> Honest level: junior / learning project. Docker training completed; DevOps diploma
> in progress at Al Nafi. This repo shows hands-on practice, not production ownership.

## Architecture
```
User -> Nginx (reverse proxy, port 80) -> Web app (Python/Flask, port 5000)
                                      -> PostgreSQL (data)
Prometheus scrapes app /metrics -> Grafana dashboards
GitHub Actions CI: lint + build Docker image + smoke test on every push
Terraform: AWS EC2 + security group (SSH/HTTP)
Ansible: install Docker, deploy this stack on the server
```

## Quick start (local)
```bash
git clone https://github.com/<username>/devops-production-stack.git
cd devops-production-stack
cp .env.example .env
docker compose up -d --build
docker compose ps
curl http://localhost/health
# App: http://localhost   Grafana: http://localhost:3000   Prometheus: http://localhost:9090
docker compose down
```

## What this demonstrates
- Dockerfile (multi-stage, non-root user, healthcheck)
- Docker Compose: app + Nginx + PostgreSQL + Prometheus + Grafana, volumes, networks, env vars
- Nginx reverse proxy configuration
- CI with GitHub Actions (build + smoke test)
- Infrastructure as Code: Terraform for AWS EC2
- Configuration management: Ansible playbook to install Docker and deploy
- Linux server operations: SSH, logs, monitoring, troubleshooting runbook

## Repo structure
- `app/` Flask app with `/` and `/health` and `/metrics` endpoints
- `nginx/` reverse proxy config
- `monitoring/` Prometheus config
- `terraform/` AWS EC2 infrastructure
- `ansible/` server setup + deploy playbook
- `scripts/` backup, health-check and deploy scripts
- `.github/workflows/ci.yml` continuous integration
- `docs/runbook.md` operations / troubleshooting guide

## Author
Mohammed Zubair Abdul Sattar — Junior DevOps Engineer, Riyadh
Docker completed | DevOps diploma studying at Al Nafi | Linux, Nginx, AWS EC2 basics
LinkedIn: https://www.linkedin.com/in/m-zubair-abdul-sattar-45ab78203
