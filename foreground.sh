#!/bin/bash

# Actualizar paquetes
apt-get update

# Instalar herramientas
apt-get install -y awscli curl wget unzip zip

# Crear carpetas
mkdir -p /home/usuario/datos-locales
mkdir -p /home/usuario/minio-data
mkdir -p /data/backups

echo "Entorno preparado para TechLogistics S.A."