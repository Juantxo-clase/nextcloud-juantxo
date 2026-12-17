#!/bin/bash
# Copia de seguridad completa de Nextcloud
# Uso: sudo bash backup-nextcloud.sh
set -e
FECHA=$(date +%Y-%m-%d_%H%M)
DESTINO=/var/backups/nextcloud/$FECHA
OCC="sudo -u www-data php /var/www/nextcloud/occ"

mkdir -p "$DESTINO"

# 1. Modo mantenimiento
$OCC maintenance:mode --on

# 2. Base de datos
mariadb-dump --single-transaction --default-character-set=utf8mb4 nextcloud > "$DESTINO/nextcloud-db.sql"

# 3. Datos de usuarios y configuración
tar -czf "$DESTINO/nextcloud-data.tar.gz" -C /var nc-data
tar -czf "$DESTINO/nextcloud-config.tar.gz" -C /var/www/nextcloud config

# 4. Fin del mantenimiento
$OCC maintenance:mode --off

ls -lh "$DESTINO"
echo "Backup completado en $DESTINO"
