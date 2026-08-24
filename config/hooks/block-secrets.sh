#!/usr/bin/env bash
#
# Hook PreToolUse de Claude Code: bloquea que se escriban secretos o archivos .env.
# A diferencia del CLAUDE.md, esto SÍ frena la acción (exit 2 = deny).
#
# Instalación: ver config/hooks/README.md

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')
CONTENT=$(echo "$INPUT" | jq -r '.tool_input.content // empty')

# Bloquear escritura a archivos de secretos
if [[ "$FILE_PATH" == *.env* ]] || [[ "$FILE_PATH" == *secret* ]] || [[ "$FILE_PATH" == *credential* ]]; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"No se permite escribir en archivos de secretos desde el agente."}}'
  exit 2
fi

# Bloquear contenido que parece una key real
if echo "$CONTENT" | grep -qiE '(sk_live_|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"El contenido parece contener un secreto real. Cargalo desde el gestor de secretos, no lo escribas en el código."}}'
  exit 2
fi

exit 0
