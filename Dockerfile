FROM codercom/code-server:ubuntu-22.04

# Définir le mot de passe pour accéder à code-server
ENV PASSWORD="votre_mot_de_passe"

# Installer les paquets de base pour supporter plusieurs langages
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    git \
    python3 \
    python3-pip \
    openjdk-17-jdk \
    nodejs \
    npm \
    ruby \
    golang-go \
    php-cli \
    clang \
    cmake \
    && apt-get clean

# Exposer le port pour code-server
EXPOSE 8080

# Lancer code-server
CMD ["code-server", "--bind-addr", "0.0.0.0:8080"]
