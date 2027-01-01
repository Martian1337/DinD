#!/usr/bin/env bash
# Starts the Docker-in-Docker daemon, then builds and starts the inner stack
# (Traefik, socket proxy, subdocker-1, subdocker-2) inside it.
#
#   ./setup.sh            start everything, reusing cached image builds
#   ./setup.sh --rebuild  rebuild the local images from scratch first, which
#                         applies the latest Debian and Alpine security fixes
set -Eeuo pipefail

# shellcheck source=scripts/common.sh
source "$(dirname "${BASH_SOURCE[0]}")/scripts/common.sh"

usage() { sed -n '2,7s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; }

rebuild=false
case "${1:-}" in
    "") ;;
    -r | --rebuild) rebuild=true ;;
    -h | --help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
esac

require_docker

log "Starting the Docker-in-Docker daemon"
host_compose up --detach --wait --wait-timeout 180 dind

if [[ "$rebuild" == true ]]; then
    log "Rebuilding the local images without the build cache"
    inner_compose build --pull --no-cache
fi

log "Building and starting the inner stack"
inner_compose up --detach --build --wait --wait-timeout 300 --remove-orphans

log "Inner stack status"
inner_compose ps

endpoint="$(host_compose port dind 80)"
log "Done. subdocker-2 is available at http://${endpoint}/"
