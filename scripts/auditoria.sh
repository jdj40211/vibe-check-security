#!/usr/bin/env bash
#
# auditoria.sh — corre los scanners de seguridad gratis sobre tu proyecto.
# Uso:  ./auditoria.sh /ruta/a/tu/proyecto
#
# NO ataca nada en vivo. Solo lee tu código en disco. Cero riesgo legal.
# Herramientas: gitleaks, trufflehog, semgrep, trivy. Si te falta alguna, te dice
# cómo instalarla y sigue con las que tengas.

set -uo pipefail

TARGET="${1:-.}"
if [[ ! -d "$TARGET" ]]; then
  echo "No existe la carpeta: $TARGET"
  echo "Uso: ./auditoria.sh /ruta/a/tu/proyecto"
  exit 1
fi
TARGET="$(cd "$TARGET" && pwd)"

echo "============================================================"
echo " Auditoría de seguridad sobre: $TARGET"
echo " $(date)"
echo "============================================================"

tiene() { command -v "$1" >/dev/null 2>&1; }
falta() { echo "  [ ] $1 no está instalado. Instalalo con: $2"; }

echo
echo ">>> 1/4  Secretos en el código (gitleaks)"
if tiene gitleaks; then
  gitleaks detect --source "$TARGET" --no-git -v || true
else
  falta gitleaks "brew install gitleaks"
fi

echo
echo ">>> 2/4  Secretos vigentes (trufflehog)"
if tiene trufflehog; then
  trufflehog filesystem "$TARGET" --only-verified || true
else
  falta trufflehog "brew install trufflehog"
fi

echo
echo ">>> 3/4  SQL injection, XSS y más (semgrep, reglas OWASP)"
if tiene semgrep; then
  semgrep --config p/owasp-top-ten "$TARGET" || true
else
  falta semgrep "pip install semgrep  (o brew install semgrep)"
fi

echo
echo ">>> 4/4  Dependencias, secretos y misconfig (trivy)"
if tiene trivy; then
  trivy fs --scanners vuln,secret,misconfig "$TARGET" || true
else
  falta trivy "brew install trivy"
fi

echo
echo "============================================================"
echo " Listo. Lo que salió acá es lo mecánico."
echo " Ahora abrí Claude Code en tu proyecto y pegale el prompt de"
echo " prompts/01-auditoria-claude-code.md para lo que estos no ven:"
echo " permisos, IDs adivinables, y tokens en el lugar equivocado."
echo "============================================================"
