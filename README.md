# GodsAmongUs

Juego original de estrategia y simulación en 3D. Una mano divina interviene en el mundo, un poblado administra recursos y una criatura gigante ayuda a sus habitantes. La jugabilidad y la dirección visual toman *Black & White 2* como referencia para una experiencia propia.

El primer hito jugable es una demo de 10 a 15 minutos en una isla para Windows x64, con un poblado, una criatura y dos milagros. El proyecto Unity se crea en la fase 2 con Unity 6.3 LTS `6000.3.29f1`. El flujo de arte es Blender 5.3, FBX y Unity URP. [Plan por fases](task_plan.md)

## Preparar un clon

Ejecuta estos comandos desde PowerShell en la raíz, con Node.js y Git disponibles.

```powershell
npx.cmd --yes skills@1.10.1 install --frozen-lockfile -a claude-code -a codex
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\tools\Check-ProjectPlan.ps1
```

Inicia Claude Code o Codex desde esa misma raíz. Ambos comparten el siguiente paso, los criterios de aceptación y los perfiles del proyecto. [Instrucciones](CLAUDE.md) · [Agentes y skills](docs/agentes-y-skills.md)

## Retomar y cerrar una subfase

- Consulta fase, siguiente paso y bloqueos en el plan y las últimas pruebas de ese ID en el progreso. [Plan](task_plan.md) · [Progreso](progress.md)
- Registra cada prueba y cada veredicto al final de `progress.md`, con el comando o escenario observado y la revisión comprobada. Una tarea se marca con `[x]` cuando su última prueba es `PASS` y su último juez registra `APROBADO`.
- En `Current Phase` escribe `Phase N` y en `Next Step` una acción como `F1.2 - Verificar la carga de perfiles`. El ID debe estar abierto en la fase activa. Cada bloqueo usa `- F1.2 - motivo y acción para desbloquear` bajo `Bloqueos activos`. Cuando se despejan todos, escribe `Ninguno.`.
- Una sola fase está `in_progress`. Las anteriores están `complete` y las siguientes `pending`. Al completar el plan, escribe `Finalizado` en los dos campos de reanudación.

Añade entradas con este formato.

```text
- F1.2 | PRUEBA | PASS | Comando o escenario y resultado observado
- F1.2 | JUEZ | APROBADO | Juez, revisión evaluada y evidencia
```

Una prueba puede quedar `PASS`, `FAIL` o `NOT_RUN`. El juez puede emitir `APROBADO`, `CAMBIOS REQUERIDOS` o `BLOQUEADO`. El último registro de cada clase determina si se puede cerrar una tarea.

El validador devuelve `0` para un estado coherente, incluidos los bloqueos bien registrados, y `1` si hay inconsistencias. Los hallazgos y decisiones de diseño permanecen en sus documentos de referencia. [Decisiones](findings.md) · [Análisis de jugabilidad](docs/analisis-jugabilidad-black-and-white-2.md)
