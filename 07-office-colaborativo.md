# Fase 9: Edición colaborativa con Nextcloud Office

## Instalación
- Nextcloud Office (richdocuments) + Collabora CODE (AppImage de richdocumentscode)
- El CODE lanzado por Nextcloud desde Apache no arrancaba (coolforkit moría al
  inicializar LibreOffice). Se ejecuta como servicio systemd propio (collabora.service)
  como www-data, solo en 127.0.0.1:9983.
- Apache hace de proxy inverso para /browser, /hosting y /cool (WebSocket),
  dentro del mismo dominio https://nextcloud-juantxo.local:8443
- Nextcloud Office configurado con "Usar su propio servidor"

## Ajustes necesarios
- libfuse2t64 y fuse3 para ejecutar el AppImage
- kernel.apparmor_restrict_unprivileged_userns=0 (/etc/sysctl.d/60-collabora.conf)
- Certificado autofirmado importado en Nextcloud y en el sistema
- allow_local_remote_servers = true y lista de permitidos WOPI
- App richdocumentscode desactivada (solo se usa su AppImage)

## Prueba
- laura y carlos editan a la vez "Plan de trabajo" en la carpeta compartida
  "Proyectos ZARK" desde dos navegadores distintos
- Se ven los dos avatares y los dos cursores editando el mismo documento
