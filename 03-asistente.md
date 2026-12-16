# Fase 5: Asistente de instalación de Nextcloud

## Acceso
- URL: https://nextcloud-juantxo.local:8443
- Aviso de certificado no seguro aceptado (es autofirmado)

## Datos introducidos en el asistente
- Usuario administrador: juantxo-admin (no se usa "admin" por seguridad)
- Carpeta de datos: /var/nc-data (fuera del directorio web)
- Base de datos: MySQL/MariaDB
  - Nombre: nextcloud
  - Usuario: nc_juantxo
  - Host: localhost

## Apps recomendadas
- Omitidas en la instalación. Se instalan una a una más adelante
  (Office, Calendario, Deck...) para controlar cada instalación.

## Comprobación desde el servidor
    sudo -u www-data php /var/www/nextcloud/occ status
- Resultado: installed: true
