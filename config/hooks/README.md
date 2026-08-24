# Hook que bloquea secretos

El `CLAUDE.md` le pide a la IA que no suba secretos. Este hook hace que no pueda,
aunque quiera. Es la diferencia entre una regla y un candado.

## Cómo instalarlo

1. Copiá `block-secrets.sh` a `.claude/hooks/` dentro de tu proyecto:
   ```bash
   mkdir -p .claude/hooks
   cp block-secrets.sh .claude/hooks/
   chmod +x .claude/hooks/block-secrets.sh
   ```
2. Copiá el contenido de `settings.json` dentro de tu `.claude/settings.json`
   (si ya tenés uno, fusioná la clave `hooks`).
3. Necesitás `jq` instalado (`brew install jq`).

A partir de ahí, cada vez que Claude Code intente escribir un `.env` o pegar una key que
parece real, la acción se bloquea antes de ejecutarse.

## Cómo funciona

Es un hook `PreToolUse`: corre ANTES de que la herramienta se ejecute. Si devuelve
`exit 2` con `permissionDecision: deny`, la acción no pasa. Un hook `PostToolUse` no
serviría para esto: corre después, cuando el archivo ya se escribió.

> Anthropic también publica un plugin oficial, `security-guidance`, que hace revisiones
> de seguridad automáticas con hooks. Pero ese solo *reporta*, no bloquea. Para bloqueo
> duro, este hook propio.
