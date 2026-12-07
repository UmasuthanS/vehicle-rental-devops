#!/bin/sh
# Automatically transferred and executed by Jenkins on Azure.
set +x
set -eu
umask 077
stage=${1:?Missing release staging directory}
app="$HOME/vehicle-rental"
mkdir -p "$app"
chmod 700 "$app"

# No persistent Docker Hub login on the VM. Use a read-only token.
export DOCKER_CONFIG="$stage/docker-config"
mkdir -p "$DOCKER_CONFIG"
docker login -u "$(cat "$stage/dockerhub-user")" --password-stdin < "$stage/dockerhub-token"
rm -f "$stage/dockerhub-token"

# Validate and pull all images before changing the active deployment files.
docker compose --env-file "$stage/.env.prod" -f "$stage/compose.prod.yaml" config --quiet
docker compose --env-file "$stage/.env.prod" -f "$stage/compose.prod.yaml" pull

# Preserve the previous configuration for troubleshooting/manual rollback.
if [ -f "$app/.env.prod" ] && [ -f "$app/compose.prod.yaml" ]; then
    cp "$app/.env.prod" "$app/.env.prod.previous"
    cp "$app/compose.prod.yaml" "$app/compose.prod.yaml.previous"
    chmod 600 "$app/.env.prod.previous"
fi
cp "$stage/compose.prod.yaml" "$app/compose.prod.yaml"
cp "$stage/.env.prod" "$app/.env.prod"
chmod 600 "$app/.env.prod"
cd "$app"

compose() { docker compose --env-file .env.prod -f compose.prod.yaml "$@"; }
# Never build on Azure. Wait for all Dockerfile/Compose health checks.
if ! compose up -d --no-build --pull never --wait --wait-timeout 300; then
    compose ps -a
    echo 'Deployment failed; inspect the VM logs. Previous configuration retained if available.' >&2
    exit 1
fi
compose ps
curl --fail --silent --show-error --max-time 10 http://127.0.0.1/health
status=$(curl --silent --show-error --max-time 10 -o /dev/null -w '%{http_code}' http://127.0.0.1/api/auth/me)
if [ "$status" != 401 ]; then
    echo "API smoke test failed: expected 401, got $status" >&2
    exit 1
fi
echo 'Azure deployment and frontend/API health checks passed.'
