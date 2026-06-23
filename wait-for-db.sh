#!/bin/bash
# Script to wait for PostgreSQL to be ready

set -e

host="$1"
port="${2:-5432}"
user="${3:-postgres}"
max_attempts=30
attempt=1

echo "🔍 Attente de PostgreSQL sur $host:$port..."

while [ $attempt -le $max_attempts ]; do
    if pg_isready -h "$host" -p "$port" -U "$user" > /dev/null 2>&1; then
        echo "✅ PostgreSQL est prêt!"
        exit 0
    fi
    
    echo "⏳ Tentative $attempt/$max_attempts - PostgreSQL pas encore prêt, nouvelle tentative dans 2s..."
    sleep 2
    attempt=$((attempt + 1))
done

echo "❌ Impossible de se connecter à PostgreSQL après $max_attempts tentatives"
exit 1
