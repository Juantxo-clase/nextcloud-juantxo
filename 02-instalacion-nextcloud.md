# Fase 3: Instalación de los archivos de Nextcloud

## Descarga
- Descargado latest.zip desde https://download.nextcloud.com/server/releases/
- Integridad comprobada con sha256sum (latest.zip: OK)

## Ubicación
- Nextcloud descomprimido en /var/www/nextcloud
- Directorio de datos de los usuarios en /var/nc-data, fuera de /var/www
  para que los archivos no se puedan descargar directamente desde la web

## Permisos
- Propietario www-data (el usuario de Apache) en /var/www/nextcloud y /var/nc-data
- /var/nc-data con permisos 750 (solo www-data puede acceder)

## Comandos usados
    cd /tmp
    wget https://download.nextcloud.com/server/releases/latest.zip
    sha256sum -c --ignore-missing latest.zip.sha256
    unzip -q latest.zip
    sudo mv nextcloud /var/www/
    sudo mkdir -p /var/nc-data
    sudo chown -R www-data:www-data /var/www/nextcloud /var/nc-data
    sudo chmod 750 /var/nc-data
