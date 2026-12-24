#!/bin/bash
set -e
echo "== Containers =="; docker compose ps
echo "== App health =="; curl -sf http://localhost/health && echo
echo "== Disk =="; df -h /
echo "== Memory =="; free -m
