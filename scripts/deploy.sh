#!/usr/bin/env bash
set -euo pipefail

# All secrets are read from environment variables.
# Export them before running this script, or source a local .env file:
#   export AWS_ACCESS_KEY_ID="..."
#   export AWS_SECRET_ACCESS_KEY="..."
#   export DB_PASSWORD="..."
#   export GITHUB_TOKEN="..."

: "${AWS_ACCESS_KEY_ID:?AWS_ACCESS_KEY_ID is not set}"
: "${AWS_SECRET_ACCESS_KEY:?AWS_SECRET_ACCESS_KEY is not set}"
: "${DB_PASSWORD:?DB_PASSWORD is not set}"
: "${GITHUB_TOKEN:?GITHUB_TOKEN is not set}"

echo "Deploying model serving infrastructure..."

# Configure AWS CLI (credentials come from env vars automatically)
aws sts get-caller-identity

# Pull latest model artifacts
docker-compose pull

# Restart services
docker-compose up -d

echo "Deployment complete."
