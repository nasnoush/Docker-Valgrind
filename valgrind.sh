#!/bin/bash

# Script pour faciliter l'utilisation de Valgrind via Docker
# Usage: ./valgrind.sh [options valgrind] programme [args du programme]

DOCKER_IMAGE="valgrind-docker"

# Construire l'image si elle n'existe pas
if [[ "$(docker images -q $DOCKER_IMAGE 2> /dev/null)" == "" ]]; then
    echo "Construction de l'image Docker Valgrind..."
    docker build -t $DOCKER_IMAGE .
fi

# Exécuter Valgrind dans le container avec le répertoire courant monté
docker run --rm \
    -v "$(pwd):/app" \
    -w /app \
    $DOCKER_IMAGE "$@"
