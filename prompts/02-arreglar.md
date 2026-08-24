# Prompt 2 — Arreglar los hallazgos

Cuando ya tengas el reporte del prompt 1, usá este para que Claude arregle sin romperte
la app.

---

Vamos a arreglar los hallazgos de seguridad de uno en uno, empezando por los críticos.
Para cada uno:

1. Mostrame el código actual y el código corregido, lado a lado.
2. Explicame en una frase por qué el nuevo es seguro.
3. No cambies comportamiento que no tenga que ver con la falla. No refactorices de más.
4. Si el arreglo necesita una librería o un cambio de configuración, decímelo antes de
   hacerlo.
5. Después de cada arreglo, decime qué debería probar yo para confirmar que no rompiste
   nada.

Arrancá por el hallazgo más grave. Pará después de cada uno y esperá a que yo te diga
"sigue" antes de pasar al próximo.
