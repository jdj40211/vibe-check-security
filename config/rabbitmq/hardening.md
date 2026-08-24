# Endurecer RabbitMQ (si tu app usa colas)

Esto no es una de las 20 fallas del video. Va aparte, para el que además de la app tiene
una cola de mensajería expuesta. Todo verificado contra la doc oficial de rabbitmq.com
en agosto de 2026.

## Lo primero: el usuario guest

RabbitMQ viene con un usuario `guest` / contraseña `guest`. Por defecto solo se puede
conectar desde localhost, pero en producción se borra y punto:

```bash
rabbitmqctl delete_user guest
```

## Un usuario por app, con permisos mínimos

Nunca compartas credenciales entre servicios. Un usuario por app, encerrado en su vhost:

```bash
# vhost dedicado
rabbitmqctl add_vhost mi_app_vhost

# usuario nuevo con contraseña fuerte
rabbitmqctl add_user mi_app_usuario 'contraseña-generada-larga-y-aleatoria'

# permisos SOLO sobre su vhost (configure, write, read)
rabbitmqctl set_permissions -p mi_app_vhost mi_app_usuario ".*" ".*" ".*"

# verificar
rabbitmqctl list_users
rabbitmqctl list_permissions -p mi_app_vhost
```

## No dejes puertos abiertos al mundo

| Puerto | Qué es | ¿Público? |
|---|---|---|
| 5672 | AMQP sin TLS | Preferí 5671 con TLS |
| 5671 | AMQP con TLS | Sí, si hay clientes externos |
| 15672 | Panel de management (HTTP) | NO directo. Túnel SSH o reverse proxy con TLS |
| 4369, 25672, 35672+ | Comunicación entre nodos del clúster | NUNCA públicos |
| 15692 | Métricas Prometheus | Usalo para monitoreo en vez de exponer el 15672 |

El panel de management (15672) es toda la administración del broker sobre HTTP: crear
usuarios, leer colas, publicar mensajes. Exponerlo a internet sin TLS es regalar el
broker. Bindealo a localhost:

```
# en rabbitmq.conf
management.tcp.ip = 127.0.0.1
```

## Actualizá — esto es de esta semana

El 18 de agosto de 2026, el equipo de RabbitMQ (Broadcom) publicó una tanda enorme de
avisos de seguridad, varios críticos. Entre ellos:

- **CVE-2026-67404 (crítica):** con OAuth2 y sin `cacertfile` configurado, la validación
  del token cae a "no verificar" y un atacante en el medio puede falsificar JWTs.
- **CVE-2026-67231 (crítica):** bypass de autenticación TLS con el plugin trust-store.
- **CVE-2026-57219 (alta):** un endpoint de la API filtra el client secret de OAuth2 sin
  pedir autenticación.

Si corrés RabbitMQ en producción con una versión anterior a **3.13.19 / 4.0.24 / 4.1.15 /
4.2.10 / 4.3.5**, actualizá cuanto antes. Fuente: la [página de seguridad oficial](https://www.rabbitmq.com/security)
y los [avisos del repo](https://github.com/rabbitmq/rabbitmq-server/security/advisories).

## Checklist

- [ ] Borré el usuario `guest`.
- [ ] Un usuario por app, con permisos solo sobre su vhost.
- [ ] 4369, 25672 y 35672+ no salen de la red del clúster.
- [ ] El panel 15672 no está expuesto a internet (localhost + túnel, o reverse proxy con TLS).
- [ ] TLS activo en AMQP (5671) con `verify_peer`.
- [ ] Si uso OAuth2, configuré `cacertfile` explícitamente.
- [ ] Estoy en una versión parcheada (≥ 3.13.19 / 4.0.24 / 4.1.15 / 4.2.10 / 4.3.5).
