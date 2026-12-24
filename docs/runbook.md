# Operations Runbook
## Start / stop
docker compose up -d --build / docker compose down
## Check health
curl http://localhost/health, docker compose ps, ./scripts/health-check.sh
## Logs
docker compose logs -f app, docker compose logs nginx
## Common issues
- Port 80 in use: sudo ss -tulpn | grep :80
- App unhealthy: docker compose logs app, check env vars and DB health
- DB connection failed: verify DATABASE_URL, db healthy in docker compose ps
- Disk full: df -h, docker system df
## Backup
./scripts/backup-db.sh
## Security
Never commit .env; restrict SSH to your IP; change default passwords; update images regularly.
