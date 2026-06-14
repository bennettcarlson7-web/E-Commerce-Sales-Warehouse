#!/usr/bin/env bash
set -euo pipefail

printf '\nStarting PostgreSQL...\n'
docker compose up -d postgres

printf '\nWaiting for PostgreSQL to become healthy...\n'
until docker compose exec -T postgres pg_isready -U ecommerce_user -d ecommerce_warehouse >/dev/null 2>&1; do
  sleep 2
done

printf '\nCreating schemas...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/01_create_schema.sql

printf '\nCreating warehouse tables...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/02_create_tables.sql

printf '\nLoading sample data...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/03_insert_sample_data.sql

printf '\nCreating marts...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/04_create_marts.sql

printf '\nRunning validation checks...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < validation/validation_checks.sql

printf '\nRunning example mart queries...\n'
docker compose exec -T postgres psql -U ecommerce_user -d ecommerce_warehouse < sql/05_query_examples.sql

printf '\nProject run completed successfully.\n'
