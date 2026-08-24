# Prompt 1 — Auditoría de seguridad con Claude Code

Pegá esto en una sesión de Claude Code abierta en la raíz de tu proyecto. Está pensado
para encontrar lo que los scanners automáticos NO ven: lógica de permisos, IDs que se
pueden adivinar, y validaciones que están en el lado equivocado.

> Ojo: el comando `/security-review` de Claude Code solo revisa el diff de tu rama
> actual, no todo el repo. Para auditar una app que ya existe, usá este prompt, no ese
> comando.

---

Sos un auditor de seguridad. Revisá este proyecto completo y buscá vulnerabilidades
reales, no teóricas. Andá archivo por archivo donde haga falta. Para cada hallazgo dame:
la ruta y la línea, qué tan grave es (crítico / alto / medio), el código exacto que está
mal, cómo lo explotaría un atacante en una frase, y el arreglo concreto con código.

Buscá específicamente estas 20 cosas:

1. Archivos `.env`, claves o credenciales versionados en git.
2. API keys reales incrustadas en el código del frontend o en variables expuestas al
   cliente (por ejemplo `NEXT_PUBLIC_*`).
3. Autorización que se valida solo en el frontend y no en el servidor.
4. Endpoints sin rate limiting, sobre todo login, registro y recuperación de contraseña.
5. Consultas SQL armadas concatenando strings con datos del usuario (inyección SQL).
6. Datos del usuario que llegan al servidor sin ninguna validación.
7. Contenido del usuario pintado como HTML crudo sin sanitizar (`dangerouslySetInnerHTML`,
   `innerHTML`, `document.write`) — riesgo de XSS.
8. Contraseñas guardadas en texto plano o con un hash débil (MD5, SHA1 sin salt).
9. Tokens de sesión guardados en `localStorage` en vez de una cookie httpOnly.
10. Rutas de administración accesibles sin verificar autenticación ni rol.
11. CORS configurado con `*` en endpoints que manejan datos privados o autenticados.
12. Registro de usuarios que no verifica el correo (permite cuentas falsas masivas).
13. IDs secuenciales (1, 2, 3) en URLs o APIs sin verificar que el recurso sea del que
    lo pide (IDOR / broken object level authorization).
14. Guardar el request body completo del usuario sin filtrar campos (mass assignment:
    el usuario se manda `isAdmin: true` y quedó).
15. Webhooks que se procesan sin verificar la firma del que los manda.
16. Stack traces o mensajes de error detallados devueltos al cliente en producción.
17. Dependencias desactualizadas con vulnerabilidades conocidas.
18. Falta de chequeo de contraseñas contra listas de filtradas conocidas.
19. Subida de archivos sin validar tipo, tamaño ni contenido.
20. Secretos o configuración sensible logueados en consola o en archivos de log.

Al final, dame una tabla ordenada por gravedad y decime cuáles arreglarías primero si
solo tuviera una hora.
