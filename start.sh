#!/bin/sh
set -e

cd /app/packages/api/.medusa/server

echo "Running Medusa DB migrations..."
npx medusa db:migrate

echo "Creating BigVora Admin user if not exists..."
npx medusa user -e "${ADMIN_EMAIL:-support@bigvora.com}" -p "${ADMIN_PASSWORD:-BigVoraAdmin@2026}" || true

echo "Seeding BigVora India INR demo data if not already seeded..."
npx medusa exec ./src/scripts/seed.js || npx medusa exec /app/packages/api/src/scripts/seed.ts || true

echo "Starting BigVora Marketplace API + Admin (/dashboard) + Seller (/seller) on port ${PORT:-9000}..."
exec npx medusa start --port "${PORT:-9000}"
