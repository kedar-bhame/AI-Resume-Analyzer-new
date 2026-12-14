#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
git fetch origin main
git reset --hard origin/main
docker compose build app
docker compose up -d
docker image prune -f
docker compose ps
