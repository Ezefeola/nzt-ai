## NZT (método genérico) nzt-v0.2.0

**Compactar sin perder el hilo.** Ahora podés hacer que Claude Code compacte la conversación antes, por ejemplo a los 300k o 400k tokens, y el agente sigue trabajando tranquilo. Así gastás menos tokens y el agente no llega a la parte del contexto en la que empieza a rendir peor.

- **El umbral lo elegís en Claude Code**, en el desplegable de Contexto de la app (o `autoCompactWindow` en tu `settings.json`). nzt no lo cambia.
- **Antes de compactar, el agente guarda el estado.** Cuando Claude Code va a compactar solo, nzt lo frena un momento y le pide al agente que actualice `Plan/state.md`: dónde está, qué hizo, qué falta y el próximo paso. En cuanto lo guarda, la compactación sigue.
- **Después de compactar, retoma desde el estado.** El agente vuelve a cargar `nzt`, relee el estado y sigue desde donde quedó, sin volver a preguntarte lo que ya está respondido.
- Actúa solo en la conversación principal y solo en trabajos con `Plan/state.md`; en una tarea directa, sin estado, solo le dice al resumen qué conservar. Para apagarlo, agregá `NZT_COMPACT_GUARD=off` en el `env` de tu `settings.json`.
- Solo en Claude Code. En Windows necesita Git Bash, que Claude Code ya usa; sin él, la compactación sigue como siempre.

**El estado existe desde el primer día.** Un trabajo planificado o por partes tiene `Plan/state.md` en cuanto tiene carpeta, no recién cuando aprobás el plan. Mientras se define qué es y cómo se hace, el agente anota después de cada ronda de preguntas dónde quedó, así una sesión nueva o una compactación retoman la entrevista sin repetir preguntas.

**Skill nueva: `nzt:skills`.** Crea, modifica o audita una skill y sus archivos de referencia según las buenas prácticas de autoría: la revisa contra nueve reglas, te da cada hallazgo con su línea, la corrige y la prueba con casos. Se invoca con `/nzt:skills` o pidiéndolo con tus palabras ("auditá esta skill").

**Para actualizar:** en Claude Code, `/plugin marketplace update nzt`, actualizá `nzt` desde `/plugin` y abrí una sesión nueva.
