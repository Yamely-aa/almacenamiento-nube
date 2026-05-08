# Paso 3 - Automatización de Backups

## Crear archivos de prueba

```bash
touch /home/usuario/datos-locales/backup1.sql

touch /home/usuario/datos-locales/foto_producto.jpg
```

## Crear script

```bash
nano migrar.sh
```

## Pegar contenido

```bash
#!/bin/bash

ENDPOINT="http://localhost:9000"
BUCKET="s3://techlogistics-assets-2026"
LOCAL_DIR="/home/usuario/datos-locales"

echo "Iniciando migración..."

aws --endpoint-url $ENDPOINT s3 sync $LOCAL_DIR $BUCKET

echo "Migración completada."
```

## Dar permisos

```bash
chmod +x migrar.sh
```

## Ejecutar

```bash
./migrar.sh
```

## Verificar archivos

```bash
aws --endpoint-url http://localhost:9000 s3 ls s3://techlogistics-assets-2026
```