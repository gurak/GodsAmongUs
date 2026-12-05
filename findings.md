# Decisiones y hallazgos de GodsAmongUs

## Decisiones de producto

- Juego para un jugador en Windows x64 con teclado y ratón. La demo reúne una isla, un poblado, una criatura gigante, la mano divina y dos milagros en una partida de 10 a 15 minutos.
- *Black & White 2*, edición base de PC, es la referencia prioritaria cuando queda abierta una decisión de jugabilidad. La comparación se hace por acciones y consecuencias observables. El mundo, los niveles, los personajes, la interfaz y el audio tienen un diseño propio.
- El escenario provisional consiste en restaurar un aljibe y abastecer al poblado antes del final de la estación. Lluvia favorece los cultivos y reparación actúa sobre edificios. F2.1 fija las reglas, el ritmo y los valores concretos.

## Tecnología y arte

- C# en Unity **6.3 LTS `6000.3.29f1`** con 3D URP. Se comprobaron en el equipo el ejecutable y el soporte de compilación de Windows x64 Mono. [Versión de Unity](https://unity.com/releases/editor/whats-new/6000.3.29f1)
- Blender **5.3** es la herramienta de modelado, rig y animación. Las fuentes `.blend` se conservan fuera de `Assets`. Los modelos se exportan como FBX, las texturas se importan aparte y los materiales se configuran en URP. [Formatos de modelos en Unity](https://docs.unity.com/en-us/engine/6000.3/manual/assets-and-media/asset-types/models/creating-dccassets/3d-formats)
- La estética de referencia es fantasía naturalista con acabado actual. La criatura y los edificios conservan una silueta clara desde arriba. La escala se comunica con movimiento, contacto con el terreno y sombras. La mano y los milagros emplean color junto con formas, iconos o contornos.
- La muestra F2.4 es un tramo de costa con una casa, un aldeano, la mano y la silueta de la criatura. Se revisan tres vistas fijas y una interacción en vídeo. La revisión comprobará si se reconoce la función del edificio, qué afecta la mano, y si la criatura transmite tamaño y peso. Se medirá la compilación con poblado visible y un efecto activo. [Capturas de referencia](https://www.mobygames.com/game/19486/black-white-2/screenshots/) · [Rendimiento en URP](https://docs.unity.com/en-us/engine/6000.3/manual/analysis/graphics-performance-profiling/in-urp)
- Unity conservará los metadatos `.meta` y la serialización de texto cuando corresponda. Se revisará el uso de Git LFS al incorporar los primeros binarios de gran tamaño.

## Trabajo asistido y continuidad

- Claude Code y Codex usan el mismo estado y las mismas asignaciones. Los perfiles de Agency Agents son específicos del repositorio. La selección de skills se registra con una versión y su motivo.
- La base de GitHub se publicó en `chore/f1-fundacion`, el alcance autorizado para la rama de trabajo. El remoto estaba vacío y GitHub anuncia esa primera rama como su HEAD.
- El consumo acordado es equilibrado. El coordinador asigna contexto, modelo y esfuerzo según la tarea. Cada subfase obtiene un veredicto independiente y conserva las pruebas que lo sustentan.
- Los manuales, perfiles y resultados externos son referencias de trabajo. Las reglas autorizadas del proyecto y los criterios comprobables están en los documentos del repositorio.
- Las búsquedas iniciales `unity testing` y `unity urp` funcionaron con find-skills. F2.3 puede revisar `nice-wolf-studio/unity-claude-skills@unity-testing` frente a la documentación de Unity Test Framework. F2.4 usará la documentación de URP como punto de partida y elegirá una skill específica si la muestra la necesita. [Candidato de pruebas](https://www.skills.sh/nice-wolf-studio/unity-claude-skills/unity-testing) · [Documentación de URP](https://docs.unity.com/en-us/engine/6000.3/manual/urp/urp-introduction)
- La auditoría de Snyk de find-skills advierte sobre las instrucciones que pueden aparecer en resultados de terceros. La búsqueda se usa para descubrir candidatos y se revisa el contenido de cada skill antes de instalarla o ejecutar sus comandos. [Auditoría de find-skills](https://www.skills.sh/vercel-labs/skills/find-skills/security/snyk)

## Pendiente en F2.1

- Definir PC, resolución, recorrido de cámara y una meta inicial de rendimiento. F2.4 prueba esa meta con la muestra.
- Precisar entrada, estado y resultado de cada acción de la demo, incluidas cancelaciones y cambios que compiten por un mismo recurso.
- Completar la guía de dirección artística con paleta, materiales de referencia, escala y cámaras de revisión.
