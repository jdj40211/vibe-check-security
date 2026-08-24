# Vibe-Check Security

Un kit para hacerle una prueba de seguridad, con Claude Code, a esa app que hiciste con IA.

Si construiste algo con IA y funciona, felicitaciones. Ahora la pregunta incómoda:
¿aguanta que alguien la mire con mala intención? Este repo tiene las 20 fallas más
comunes de una app vibecodeada, las herramientas gratis que las detectan, y los prompts
para que Claude Code te las busque y te las arregle.

> **Esto no te vuelve inhackeable.** Ninguna herramienta lo hace. Esto sube el costo de
> hackearte: pasás de "cae en 5 minutos" a "no vale la pena". Con eso ya te sacaste de
> encima al 95%.

## Cómo se usa

1. Leé la [guía completa en PDF](GUIA.pdf) primero. Explica cada falla y por qué importa.
2. Corré la auditoría automática de un comando:
   ```bash
   ./scripts/auditoria.sh /ruta/a/tu/proyecto
   ```
   Esto te instala (si te faltan) y corre gitleaks, trufflehog, semgrep y trivy sobre
   tu código. En minutos tenés un reporte de lo que está mal.
3. Abrí Claude Code en tu proyecto y pegale el [prompt de auditoría](prompts/01-auditoria-claude-code.md).
   Las herramientas pescan lo mecánico; Claude pesca lo que ellas no ven (lógica de
   permisos, IDs adivinables, tokens en el lugar equivocado).
4. Blindá el proyecto para adelante con los [archivos de config](config/): un CLAUDE.md
   de seguridad, un hook que bloquea que se suban secretos, y la GitHub Action oficial
   de Anthropic que revisa cada PR.

## Qué hay acá

| Carpeta | Qué es |
|---|---|
| `GUIA.pdf` | La guía completa: las 20 fallas explicadas + RabbitMQ + advertencias. |
| `prompts/` | Prompts listos para pegar en Claude Code. |
| `scripts/auditoria.sh` | Un comando que corre todos los scanners sobre tu repo. |
| `config/` | CLAUDE.md de seguridad, hook anti-secretos, GitHub Action. |

## Las herramientas (todas gratis y open source)

Datos verificados en agosto de 2026 contra la API de GitHub. Las estrellas cambian; el
punto es que ninguna de estas es un juguete.

| Herramienta | Para qué | Estrellas |
|---|---|---|
| [gitleaks](https://github.com/gitleaks/gitleaks) | Secretos y API keys en el código | ~29k |
| [trufflehog](https://github.com/trufflesecurity/trufflehog) | Secretos, y verifica si la key sigue viva | ~27k |
| [semgrep](https://github.com/semgrep/semgrep) | SQL injection, XSS y más (SAST) | ~16k |
| [trivy](https://github.com/aquasecurity/trivy) | Dependencias, contenedores, misconfig | ~37k |
| [osv-scanner](https://github.com/google/osv-scanner) | Vulnerabilidades en dependencias | ~11k |
| [OWASP ZAP](https://github.com/zaproxy/zaproxy) | Escaneo de la app corriendo (DAST) | ~16k |
| [nuclei](https://github.com/projectdiscovery/nuclei) | Escaneo por plantillas de la app corriendo | ~31k |

## Antes de escanear algo: leé esto

Las últimas dos herramientas (ZAP y nuclei) **atacan una aplicación en vivo**. Usalas
**solo contra tu propia app**, la que vos desplegaste y controlás.

Escanear la app o el servidor de otro sin permiso escrito es delito en casi todo el mundo
(la CFAA en Estados Unidos y leyes equivalentes en LATAM y la UE), aunque el escaneo
parezca inofensivo y aunque "solo estabas mirando". No apuntes estas herramientas a un
dominio, una IP o un rango que no sea tuyo. Ni para probar.

## Créditos

Hecho por [@juandavidsierraa](https://instagram.com/juandavidsierraa). Las herramientas
son de sus respectivos autores; acá solo están reunidas y explicadas. La GitHub Action de
revisión es [oficial de Anthropic](https://github.com/anthropics/claude-code-security-review).

Licencia MIT. Usalo, forkealo, mejoralo.
