FROM ubuntu:22.04

# Installation des dépendances et de Valgrind
RUN apt-get update && apt-get install -y \
    valgrind \
    gcc \
    g++ \
    make \
    cmake \
    gdb \
    && rm -rf /var/lib/apt/lists/*

# Définir le répertoire de travail
WORKDIR /app

# Point d'entrée par défaut
ENTRYPOINT ["valgrind"]
CMD ["--version"]
