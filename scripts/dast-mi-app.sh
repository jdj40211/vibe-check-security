#!/usr/bin/env bash
#
# dast-mi-app.sh — escaneo de tu app EN VIVO (DAST) con OWASP ZAP.
#
# ============================ LEÉ ESTO ============================
# Esto ESCANEA UNA APP CORRIENDO. Usalo SOLO contra una app TUYA, que
# vos desplegaste y controlás.
#
# Escanear la app, la URL o el servidor de otra persona sin permiso
# ESCRITO es delito en casi todo el mundo (CFAA en EE.UU. y equivalentes
# en LATAM y la UE), aunque parezca inofensivo. No lo apuntes a un
# dominio que no sea tuyo. Ni para probar.
# =================================================================
#
# Uso:  ./dast-mi-app.sh https://mi-app-propia.com
# Requiere Docker.

set -uo pipefail

URL="${1:-}"
if [[ -z "$URL" ]]; then
  echo "Uso: ./dast-mi-app.sh https://TU-app-propia.com"
  exit 1
fi
if [[ ! "$URL" =~ ^https?:// ]]; then
  echo "La URL tiene que empezar con http:// o https://"
  exit 1
fi

echo "Vas a escanear: $URL"
echo "Confirmá que esta app es TUYA y que tenés permiso para escanearla."
read -r -p "Escribí 'es mia' para seguir: " OK
if [[ "$OK" != "es mia" ]]; then
  echo "Cancelado. Bien hecho."
  exit 0
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "Necesitás Docker para esto. Instalalo y volvé."
  exit 1
fi

echo ">>> Corriendo ZAP baseline scan (pasivo, no ataca, solo mira)..."
docker run --rm -t ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t "$URL" -I

echo
echo "Listo. El baseline es pasivo: te muestra lo que se ve desde afuera"
echo "sin atacar. Para un escaneo más profundo, leé la doc de ZAP, y"
echo "recordá: solo contra tu propia app."
