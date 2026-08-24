# Prompt 3 — Que la IA no vuelva a meter la falla

El problema de fondo: le pedís a la IA una feature y te la hace, pero sin pensar en
seguridad salvo que se lo digas. La solución no es acordarte cada vez. Es dejarle las
reglas escritas y, para lo crítico, un candado que no dependa de que se acuerde.

Pegá esto en Claude Code:

---

Agregá al `CLAUDE.md` de este proyecto una sección de seguridad con estas reglas, y de
ahora en adelante seguílas en todo lo que escribas:

- Validá toda entrada del usuario en el servidor. Nunca confíes solo en la validación
  del frontend.
- Nunca pongas API keys, secretos ni credenciales en código del frontend, ni en
  variables expuestas al cliente (`NEXT_PUBLIC_*`), ni en archivos versionados.
- Usá consultas parametrizadas o el query builder del ORM. Nunca metas datos del usuario
  dentro de un string de SQL.
- Sanitizá antes de inyectar cualquier cosa en el DOM. No uses `dangerouslySetInnerHTML`,
  `innerHTML` ni `document.write` con contenido del usuario.
- Toda ruta bajo `/admin` verifica autorización antes de leer o escribir en la base.
- Compará tokens y secretos con una comparación de tiempo constante
  (`crypto.timingSafeEqual`), no con `===`.
- Guardá tokens de sesión en cookies httpOnly, no en `localStorage`.

---

**Importante, y esto es lo que casi nadie sabe:** el `CLAUDE.md` es *contexto*, no una
regla que se obligue a cumplir. La IA lo lee y normalmente lo respeta, pero no está
garantizado. Para lo que de verdad no puede fallar (que nunca se suba un secreto), no
alcanza con escribirlo: hace falta un candado. Ese candado es el hook de la carpeta
[`config/hooks/`](../config/hooks/), que **bloquea** la acción, no solo la sugiere.
