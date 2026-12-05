# Plan de GodsAmongUs

## Goal

Crear un juego de estrategia y simulación en 3D para un jugador en el que una mano divina, un poblado y una criatura gigante interactúan a través de recursos, órdenes y milagros. El primer hito es una demo para Windows de 10 a 15 minutos en una isla.

## Next Step

F1.6 - Resolver la autorización de la prueba de reanudación en Claude Code y Codex y registrar su veredicto.

## Current Phase

Phase 1

## Bloqueos activos

- F1.6 - Pendiente confirmar si la prueba puede enviar a ambos clientes las instrucciones, la fase activa, el siguiente paso y los alias de las skills.

## Phases

### Phase 1: Git y continuidad

- **Status:** in_progress
- [x] F1.1 Configurar el remoto, la rama de trabajo y la autoría local.
- [x] F1.2 Incorporar perfiles de Agency Agents, jueces y skills reproducibles para Claude Code y Codex.
- [x] F1.3 Crear las instrucciones comunes, el plan, el registro y las decisiones iniciales.
- [x] F1.4 Documentar y contrastar el análisis de jugabilidad de *Black & White 2*.
- [x] F1.5 Implementar el validador de estado y probar estados coherentes e inconsistentes.
- [ ] F1.6 Verificar la reanudación limpia y publicar la base en GitHub.

Salida. Un clon recupera la fase, el siguiente paso, las skills y la ruta de asignación y revisión de una tarea. Cada sistema principal del análisis tiene fuente, adaptación y prueba.

### Phase 2: Base de Unity y muestra visual

- **Status:** pending
- [ ] F2.1 Definir las reglas de la demo, la guía de arte y sus pruebas a partir del análisis.
- [ ] F2.2 Crear el proyecto Unity 6.3 LTS `6000.3.29f1`, C#, 3D URP y Windows x64.
- [ ] F2.3 Preparar la escena de pruebas y configurar Unity Test Framework.
- [ ] F2.4 Crear una muestra de costa con una casa, un aldeano, la mano y la silueta de la criatura.

Salida. Una compilación de Windows se abre correctamente. La muestra lleva tres capturas con cámaras reproducibles y un vídeo corto de una interacción. La revisión mide legibilidad, escala, apariencia y rendimiento en el PC de referencia.

### Phase 3: Mecánicas principales

- **Status:** pending
- [ ] F3.1 Implementar cámara y mano con selección, agarre, transporte y liberación.
- [ ] F3.2 Implementar recolección de comida y madera, almacenamiento y construcción del poblado.
- [ ] F3.3 Implementar movimiento, órdenes de acarreo y señales de intención de la criatura.
- [ ] F3.4 Implementar los milagros de lluvia para cultivos y reparación para edificios.

Salida. Cada mecánica pasa sus pruebas, incluidas selección a distinto zoom, objetivo inválido, recursos insuficientes y órdenes interrumpidas.

### Phase 4: Primera partida completa

- **Status:** pending
- [ ] F4.1 Integrar mano, poblado, criatura y milagros en una isla y aplicar el acabado de la muestra.
- [ ] F4.2 Añadir objetivo, instrucciones, victoria, derrota y reinicio.
- [ ] F4.3 Añadir guardado local versionado y comprobar la recuperación de una partida.

Salida. La demo permite ganar, perder, reiniciar y recuperar una partida. El objetivo provisional es restaurar el aljibe y abastecer al poblado antes de que termine la estación.

### Phase 5: Arte y jugabilidad

- **Status:** pending
- [ ] F5.1 Extender el acabado gráfico a la zona jugable.
- [ ] F5.2 Completar animaciones, audio e interfaz.
- [ ] F5.3 Observar partidas de prueba y ajustar el ritmo y la claridad de las acciones.

Salida. La demo se puede jugar sin ayuda y cada recurso usado tiene procedencia registrada. Las vistas de referencia permiten evaluar los cambios de arte.

### Phase 6: Estabilización

- **Status:** pending
- [ ] F6.1 Probar regresiones y carga de partidas dañadas o incompatibles.
- [ ] F6.2 Medir el rendimiento cerca del poblado y con la isla a la vista.
- [ ] F6.3 Compilar y jugar desde un clon limpio.

Salida. El registro identifica la revisión, el equipo, los escenarios medidos y el resultado de la compilación limpia.

### Phase 7: Entrega y mantenimiento

- **Status:** pending
- [ ] F7.1 Etiquetar, empaquetar y comprobar la demo de Windows.
- [ ] F7.2 Registrar incidencias y priorizar el siguiente incremento con el análisis como referencia.

Salida. La demo queda identificada por su versión, su commit y sus instrucciones de ejecución.

## Decisions Made

Las decisiones ratificadas, sus motivos y las cuestiones pendientes se mantienen en [findings.md](findings.md).

## Errors Encountered

| Error | Resolución |
|---|---|
| La consulta inicial a GitHub encontró la red restringida del entorno. | El clon del remoto indicado se completó con acceso de red autorizado. |
| El ejecutor de PowerShell dejó de iniciar bajo el entorno restringido después de instalar las skills. | Las verificaciones y operaciones necesarias continuaron con autorizaciones acotadas al repositorio, a la red o a las pruebas temporales. |
| La revisión automática rechazó publicar directamente en main con el permiso para una rama de trabajo. | La base se publicó en la rama autorizada chore/f1-fundacion y se comprobó su hash. |
