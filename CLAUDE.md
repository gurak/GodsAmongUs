# Instrucciones de GodsAmongUs

## Diseño y alcance

- GodsAmongUs es un juego original de estrategia y simulación 3D para un jugador. La demo tiene un poblado, una criatura gigante, la mano divina y dos milagros.
- Si una decisión de jugabilidad queda abierta, prevalece *Black & White 2* como referencia de comportamiento y control. Consulta su análisis antes de tocar una mecánica y registra la adaptación acordada. El mundo, los personajes, los niveles, la interfaz y el audio son propios. [Análisis de jugabilidad](docs/analisis-jugabilidad-black-and-white-2.md)
- El aspecto toma como referencia su fantasía naturalista y su escala, con iluminación, materiales y animaciones actuales. El flujo de modelos es Blender 5.3, FBX y Unity 6.3 LTS `6000.3.29f1` con C#, URP y Windows x64.

## Inicio de sesión

1. Lee el objetivo, la fase activa, el siguiente paso y los bloqueos en el plan. Contrasta los últimos registros de ese ID y las decisiones relevantes. [Plan](task_plan.md) · [Progreso](progress.md) · [Decisiones](findings.md)
2. Ejecuta `git status --short --branch` y `git diff --stat`. Consulta `git log -5 --oneline` cuando exista un commit. Conserva los cambios de otras personas y revisa los archivos que afectan a tu tarea.
3. Usa el ID vigente, fija los archivos que corresponden y lee su criterio de salida. Si el trabajo está bloqueado, registra la causa y sigue con una acción independiente de la misma fase o con la comprobación que permita resolverlo.

## Especialistas y verificación

- El coordinador elige un especialista por subfase usando la matriz de Claude Code y Codex. Pasa el ID, los archivos asignados, las decisiones relevantes y la prueba esperada. Si reparte trabajo en paralelo, cada agente conserva un alcance de archivos distinto. [Agentes y skills](docs/agentes-y-skills.md)
- Para un tipo de trabajo nuevo, usa `godsamongus-find-skills` para buscar una skill específica y revisa su origen, revisión, dependencias y compatibilidad. Reutiliza una elección documentada mientras siga ajustándose a la tarea.
- Aplica `godsamongus-ponytail full` al programar y revisar cambios. Reutiliza lo que ya funciona, conserva las comprobaciones y mantén el cambio legible. La matriz fija modelos ligeros para rutina, esfuerzo medio para desarrollo y esfuerzo alto para decisiones delicadas.
- Cada subfase se cierra con pruebas observadas y un juez distinto del ejecutor. El juez comprueba la revisión exacta y anota `APROBADO`, `CAMBIOS REQUERIDOS` o `BLOQUEADO` con evidencia. En hitos jugables se añaden las revisiones técnica, de jugabilidad y visual que correspondan.
- El coordinador actualiza el estado. Registra pruebas, veredictos y bloqueos en el progreso, actualiza el plan y ejecuta el validador antes de cerrar. La publicación sigue el alcance autorizado para el repositorio.

## Trabajo en Unity

- Mantén la misma unidad de escala entre Blender y Unity y revisa los pivotes de las exportaciones. Versiona `Assets` y sus `.meta`, `Packages` y `ProjectSettings`. Conserva las fuentes editables de los modelos fuera de `Assets`.
- En cada mecánica, conecta la entrada con una regla comprobable y un resultado que el jugador pueda percibir. Prueba las rutas normales, los objetivos inválidos y las cancelaciones relevantes. Para una muestra visual, conserva las capturas y mide una compilación de Windows en el escenario acordado.
