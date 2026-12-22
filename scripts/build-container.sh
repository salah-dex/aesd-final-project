#!/bin/bash
set -e

export LOCAL_UID=$(id -u)
export LOCAL_GID=$(id -g)

echo "UID=$LOCAL_UID GID=$LOCAL_GID"

docker compose run --build --rm build