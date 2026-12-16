# Fase 6: Avisos de seguridad del panel de administración

## Avisos corregidos
- Límite de memoria PHP y OPcache: php.ini (memory_limit 512M, opcache.interned_strings_buffer 16)
- Memcache: APCu como caché local (memcache.local) y apc.enable_cli=1
- Bloqueo transaccional de archivos: Redis (memcache.locking)
- Tareas en segundo plano: cron de www-data cada 5 minutos
- Ventana de mantenimiento (01:00), región telefónica ES, migraciones MIME e índices de la BD
- El servidor no podía conectarse a sí mismo:
  - /etc/hosts: 127.0.0.1 nextcloud-juantxo.local
  - Apache escuchando también en 8443 (Listen 8443) y VirtualHost *:443 *:8443
- Base de datos: innodb_log_file_size 256M, slow_query_log, long_query_time 2,
  READ-COMMITTED (archivo 90-nextcloud.cnf)
- ID del servidor (serverid 1) e imagick con soporte SVG
- Errores en el registro: PCRE JIT desactivado (pcre.jit=0) y registro vaciado

## Avisos informativos que quedan
- Segundo factor: recomendación, no obligatorio
- Correo electrónico: no hay servidor de correo en el entorno de prácticas
