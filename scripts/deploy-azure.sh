#!/bin/sh
# Runs on the Jenkins rootless Docker agent, not inside Azure.
set +x
set -eu
umask 077

: "${AZURE_HOST:?Missing Azure host}"
: "${AZURE_USER:?Missing Azure SSH user}"
: "${AZURE_SSH_KEY:?Missing Azure SSH key}"
: "${AZURE_KNOWN_HOSTS:?Missing verified known_hosts file}"
: "${DOCKER_USER:?Missing Docker Hub username}"
: "${DOCKER_PULL_TOKEN:?Missing Docker Hub pull token}"
: "${BUILD_NUMBER:?Missing Jenkins build number}"
: "${FRONTEND_URL:?Missing browser origin}"
: "${DB_PASSWORD:?Missing DB password}"
: "${MYSQL_ROOT_PASSWORD:?Missing MySQL root password}"
: "${JWT_SECRET:?Missing JWT secret}"

# Restrict inputs used as SSH destinations and image names.
case "$AZURE_HOST" in -*|*[!a-zA-Z0-9.-]*) echo 'Invalid Azure host'; exit 1;; esac
case "$AZURE_USER" in -*|*[!a-zA-Z0-9_-]*) echo 'Invalid Azure username'; exit 1;; esac
case "$DOCKER_USER" in *[!a-z0-9_-]*) echo 'Invalid Docker Hub username'; exit 1;; esac
case "$BUILD_NUMBER" in *[!0-9]*) echo 'Invalid build number'; exit 1;; esac
if ! printf '%s\n' "$FRONTEND_URL" | grep -Eq '^https?://[A-Za-z0-9.-]+(:[0-9]+)?$'; then
    echo 'FRONTEND_URL must be the exact browser origin, without a trailing slash or path.'
    exit 1
fi
case "$FRONTEND_URL" in
    https://*) NODE_ENV=production;;
    http://*) NODE_ENV=development; echo 'HTTP evaluation mode: restrict port 80 to trusted test IPs.';;
    *) exit 1;;
esac
if [ "${#JWT_SECRET}" -lt 32 ]; then echo 'JWT secret must have at least 32 characters.'; exit 1; fi

# Write only dotenv-safe single-line values. Hex secrets are recommended.
# Reject other characters instead of accidentally interpolating or corrupting secrets.
write_env() {
    case "$2" in ''|*[!a-zA-Z0-9._~+/@%:=!-]*)
        echo "Unsupported characters in $1. Use a random hex value or a compatible credential." >&2
        return 1;;
    esac
    printf '%s=%s\n' "$1" "$2"
}

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
trap 'exit 1' HUP INT TERM
cp compose.prod.yaml scripts/remote-deploy.sh "$stage/"
{
    write_env DOCKER_USER "$DOCKER_USER"
    write_env IMAGE_TAG "$BUILD_NUMBER"
    write_env DB_NAME vehicle_rental
    write_env DB_USER vehicle_app
    write_env DB_PASSWORD "$DB_PASSWORD"
    write_env MYSQL_ROOT_PASSWORD "$MYSQL_ROOT_PASSWORD"
    write_env JWT_SECRET "$JWT_SECRET"
    write_env JWT_EXPIRES_IN 1h
    write_env FRONTEND_URL "$FRONTEND_URL"
    write_env NODE_ENV "$NODE_ENV"
} > "$stage/.env.prod"
printf '%s' "$DOCKER_PULL_TOKEN" > "$stage/dockerhub-token"
printf '%s\n' "$DOCKER_USER" > "$stage/dockerhub-user"

tar -C "$stage" -cf "$stage/release.tar" compose.prod.yaml .env.prod remote-deploy.sh dockerhub-token dockerhub-user
# SSH receives the release package on stdin. No secrets in command-line arguments.
ssh -i "$AZURE_SSH_KEY" -o IdentitiesOnly=yes -o BatchMode=yes \
    -o StrictHostKeyChecking=yes -o UserKnownHostsFile="$AZURE_KNOWN_HOSTS" \
    -o ConnectTimeout=15 "$AZURE_USER@$AZURE_HOST" \
    'set -eu; umask 077; stage=$(mktemp -d); trap '\''rm -rf "$stage"'\'' EXIT; tar -xf - -C "$stage"; sh "$stage/remote-deploy.sh" "$stage"' \
    < "$stage/release.tar"
