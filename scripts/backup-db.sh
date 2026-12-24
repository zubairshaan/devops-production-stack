#!/bin/bash
set -e
mkdir -p backups
docker exec devops-db pg_dump -U "${POSTGRES_USER:-appuser}" "${POSTGRES_DB:-appdb}" > "backups/db-$(date +%F-%H%M).sql"
echo "Backup done"
