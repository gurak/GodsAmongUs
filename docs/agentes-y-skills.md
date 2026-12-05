# Agentes y skills de GodsAmongUs

## Perfiles del proyecto

Los nueve perfiles están en `.claude/agents/*.md` para Claude Code y en `.codex/agents/*.toml` para Codex. En ambos clientes se invocan por el mismo nombre. Cada perfil define su responsabilidad, su alcance y qué evidencia debe devolver. Proceden de [Agency Agents, revisión dca2ec4](https://github.com/msitarzewski/agency-agents/tree/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1), con adaptaciones para GodsAmongUs bajo la [licencia MIT original](agency-agents.LICENSE).

| Perfil | Encargo habitual | Fuente fijada |
| --- | --- | --- |
| `godsamongus-git-workflow-master` | Estado Git, diffs y commits autorizados | [Git Workflow Master](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/engineering/engineering-git-workflow-master.md) |
| `godsamongus-game-designer` | Mecánicas, progresión y pruebas jugables | [Game Designer](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/game-development/game-designer.md) |
| `godsamongus-unity-architect` | Arquitectura e implementación en Unity | [Unity Architect](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/game-development/unity/unity-architect.md) |
| `godsamongus-technical-artist` | Assets, importación, materiales y VFX | [Technical Artist](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/game-development/technical-artist.md) |
| `godsamongus-test-results-analyzer` | Resultados de pruebas y cobertura de criterios | [Test Results Analyzer](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/testing/testing-test-results-analyzer.md) |
| `godsamongus-performance-benchmarker` | Escenarios repetibles y métricas de Unity | [Performance Benchmarker](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/testing/testing-performance-benchmarker.md) |
| `godsamongus-code-reviewer` | Juicio independiente sobre cambios técnicos | [Code Reviewer](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/engineering/engineering-code-reviewer.md) |
| `godsamongus-evidence-collector` | Capturas, reproducción visual y revisión de evidencia | [Evidence Collector](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/testing/testing-evidence-collector.md) |
| `godsamongus-reality-checker` | Juicio independiente de aceptación e integración | [Reality Checker](https://github.com/msitarzewski/agency-agents/blob/dca2ec4dfad654e7e0b355786aa79566ecdeb7d1/testing/testing-reality-checker.md) |

## Asignación por subfase

Cada nombre de perfil de la tabla anterior empieza por `godsamongus-`. Al cerrar F4.1 y F7.1, añade al juez principal las revisiones de jugabilidad y visual que correspondan a lo entregado.

| Subfases | Especialista | Juez principal |
|---|---|---|
| F1.1, F1.2 | Git Workflow Master | Code Reviewer |
| F1.3, F1.6, F7.1 | Git Workflow Master | Reality Checker |
| F1.4, F2.1, F4.2, F5.3, F7.2 | Game Designer | Reality Checker |
| F1.5 | Test Results Analyzer | Code Reviewer |
| F2.2, F3.1–F3.4, F4.1, F4.3 | Unity Architect | Code Reviewer |
| F2.3, F6.1, F6.3 | Test Results Analyzer | Reality Checker |
| F2.4, F5.1, F5.2 | Technical Artist | Evidence Collector |
| F6.2 | Performance Benchmarker | Reality Checker |

## Modelo y esfuerzo por encargo

El coordinador elige ambos valores para el especialista y para el juez según la complejidad real de sus encargos.

| Trabajo | Codex | Claude Code |
| --- | --- | --- |
| Git rutinario, inventario o lectura de logs de pruebas | `gpt-6-luna` · `low` | `haiku` · `low` |
| Diseño, implementación, arte o revisión habitual | `gpt-6.2-sol` · `medium` | `sonnet` · `medium` |
| Arquitectura compleja, partidas guardadas o fallos de causa incierta | `gpt-6.2-astra` · `high` | `opus` · `high` |

- En Codex, indica el perfil como `agent_type` y pasa `model` y `reasoning_effort` al invocar el subagente. Los TOML dejan esos campos libres para que prevalezca la invocación. En lanzamientos que requieren contexto nuevo al especificar esos valores, pasa solo la entrega descrita abajo. [Configuración de subagentes de Codex](https://developers.openai.com/codex/subagents)
- En Claude Code, puedes ejecutar cada encargo en una sesión del perfil con modelo y esfuerzo explícitos. Por ejemplo, desde la raíz usa `claude --agent godsamongus-code-reviewer --model sonnet --effort medium` y entrega al juez únicamente el alcance de su revisión. [Referencia de Claude Code](https://code.claude.com/docs/en/cli-reference)
- Si el modelo solicitado falta, usa `gpt-6.2-sol` o `sonnet` según el cliente y conserva el esfuerzo solicitado cuando esté disponible. Si ese modelo también falta, usa el modelo permitido de la sesión. Si el proveedor ofrece Haiku sin ajuste de esfuerzo, conserva su valor predeterminado. Registra el modelo y el esfuerzo efectivos y el motivo de la sustitución.

## Entrega y juicio de cada subfase

1. Asigna un especialista para producir la entrega y un juez distinto que no haya ejecutado el encargo. Parte de un contexto nuevo para el juez.
2. Entrega al juez solo el ID de la subfase, los archivos, el criterio de aceptación y la evidencia. La evidencia identifica la revisión o el diff exactos e incluye rutas o comandos de reproducción.
3. El juez lee o reproduce la evidencia dentro del alcance en modo de solo lectura y devuelve **APROBADO**, **CAMBIOS REQUERIDOS** o **BLOQUEADO** para esa revisión o diff. Si la entrega cambia, vuelve a validar el diff actualizado antes de cerrar.
4. En los hitos comprueba por separado la evidencia técnica, de jugabilidad y visual que corresponda. Usa pruebas o logs para lo técnico, recorrido y resultados observados para jugabilidad, y capturas anotadas para lo visual. El coordinador registra en la bitácora canónica el dictamen, la revisión, la evidencia y cualquier comprobación pendiente.

La delegación se limita a los archivos y criterios asignados. Mantén los permisos del proyecto y evita force pushes, ampliaciones de permisos y cambios de alcance.

## Instalar y restaurar las skills

Ejecuta estos comandos desde `F:\GodsAmongUs` para aprovisionar las copias del proyecto. Los alias `godsamongus-*` permiten escogerlas aunque ya existan copias personales de las mismas skills.

```powershell
npx.cmd --yes skills@1.10.1 add vercel-labs/skills@v1.10.1 --skill find-skills --rename godsamongus-find-skills -a claude-code -a codex --copy -y
npx.cmd --yes skills@1.10.1 add DietrichGebert/ponytail@v5.3.3 --skill ponytail --rename godsamongus-ponytail -a claude-code -a codex --copy -y
```

Para restaurar las entradas fijadas en `skills-lock.json` en otra copia del repositorio usa el mismo cliente desde la raíz.

```powershell
npx.cmd --yes skills@1.10.1 install --frozen-lockfile -a claude-code -a codex
```

- Usa `godsamongus-find-skills` cuando aparezca un tipo de trabajo nuevo. Antes de elegir una skill, revisa su código e instrucciones, sus dependencias y su compatibilidad con Unity y Windows. Registra un enlace a la revisión elegida junto con la razón de la elección.
- Usa `godsamongus-ponytail` en modo `full` para tareas de código. Reduce el cambio a lo necesario para cumplir el criterio y conserva las pruebas y la evidencia exigidas.
