# Paso 1 - Lanzar MinIO

MinIO simulará AWS S3 localmente.

## Descargar MinIO

```bash
wget https://dl.min.io/server/minio/release/linux-amd64/minio
```

## Dar permisos

```bash
chmod +x minio
```

## Iniciar servidor

```bash
./minio server /home/usuario/minio-data --console-address ":9001" --address ":9000" &
```

## Verificar

Abrir en navegador:

http://localhost:9001

Credenciales:
- Usuario: minioadmin
- Password: minioadmin