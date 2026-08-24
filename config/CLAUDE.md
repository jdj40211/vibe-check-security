# Sección de seguridad para tu CLAUDE.md

Copiá este bloque dentro del CLAUDE.md de tu proyecto. Son reglas que Claude Code lee
como contexto y sigue al escribir código.

Ojo: esto es contexto, no un candado. Para lo crítico (que nunca se suba un secreto),
sumá el hook de `config/hooks/`, que sí bloquea.

---

## Seguridad

- Validá toda entrada del usuario en el servidor. Nunca confíes solo en el frontend.
- Nunca pongas API keys, secretos ni credenciales en el frontend, en variables
  expuestas al cliente (`NEXT_PUBLIC_*`), ni en archivos versionados.
- Usá consultas parametrizadas o el query builder del ORM. Nunca concatenes datos del
  usuario dentro de un string de SQL.
- Sanitizá antes de inyectar en el DOM. Nada de `dangerouslySetInnerHTML`, `innerHTML`
  ni `document.write` con contenido del usuario.
- Toda ruta bajo `/admin` verifica autorización antes de tocar la base.
- Compará tokens y secretos con `crypto.timingSafeEqual`, no con `===`.
- Guardá tokens de sesión en cookies httpOnly, no en `localStorage`.
- Verificá la firma de todo webhook antes de procesarlo.
- No devuelvas stack traces al cliente en producción.
