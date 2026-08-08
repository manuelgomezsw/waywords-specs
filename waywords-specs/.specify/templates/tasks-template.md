---

description: "Task list template for feature implementation"
---

# Tareas: [NOMBRE DE FUNCIONALIDAD]

**Entrada**: Documentos de diseño desde `/specs/[###-nombre-funcionalidad]/`

**Requisitos Previos**: plan.md (requerido), spec.md (requerido para historias de usuario), research.md, data-model.md, contracts/

**Pruebas**: Los ejemplos a continuación incluyen tareas de prueba. Las pruebas son OPCIONALES - solo inclúyelas si se solicitan explícitamente en la especificación de funcionalidad.

**Organización**: Las tareas se agrupan por historia de usuario para permitir la implementación y prueba independiente de cada historia.

**⚠️ IMPORTANTE - LENGUAJE DE IMPLEMENTACIÓN**: 
Aunque esta especificación está en **español**, toda la **implementación del código debe estar en INGLÉS**:
- Nombres de variables, funciones y clases: **INGLÉS**
- Comentarios de código: **INGLÉS**
- Mensajes de error y logs: **INGLÉS**
- Documentación del código: **INGLÉS**
- Nombres de archivos y directorios: **INGLÉS**

## Formato: `[ID] [P?] [Story] Descripción`

- **[P]**: Puede ejecutarse en paralelo (archivos diferentes, sin dependencias)
- **[Story]**: A cuál historia de usuario pertenece esta tarea (ej., HU1, HU2, HU3)
- Incluir rutas de archivo exactas en descripciones

## Convenciones de Rutas

- **Proyecto único**: `src/`, `tests/` en raíz del repositorio
- **Aplicación web**: `backend/src/`, `frontend/src/`
- **Mobile**: `api/src/`, `ios/src/` o `android/src/`
- Las rutas mostradas abajo asumen proyecto único - ajusta basado en la estructura de plan.md

<!--
  ============================================================================
  IMPORTANTE: Las tareas a continuación son TAREAS DE EJEMPLO solo para ilustración.

  El comando /speckit-tasks DEBE reemplazar estas con tareas reales basadas en:
  - Historias de usuario de spec.md (con sus prioridades P1, P2, P3...)
  - Requisitos de funcionalidad de plan.md
  - Entidades de data-model.md
  - Endpoints de contracts/

  Las tareas DEBEN ser organizadas por historia de usuario para que cada historia pueda ser:
  - Implementada independientemente
  - Testeada independientemente
  - Entregada como un incremento MVP

  NO mantengas estas tareas de ejemplo en el archivo tasks.md generado.
  
  ⚠️ RECORDATORIO: Toda la implementación (código, variables, funciones, comentarios) 
  debe estar en INGLÉS, aunque esta especificación esté en español.
  ============================================================================
-->

## Fase 1: Configuración (Infraestructura Compartida)

**Propósito**: Inicialización del proyecto y estructura básica

- [ ] T001 Crear estructura del proyecto según plan de implementación (implementar en INGLÉS)
- [ ] T002 Inicializar proyecto [lenguaje] con dependencias [framework] (nombres en INGLÉS)
- [ ] T003 [P] Configurar herramientas de linting y formateo (código en INGLÉS)

---

## Fase 2: Fundamental (Requisitos Previos Bloqueantes)

**Propósito**: Infraestructura central que DEBE estar completa antes de que CUALQUIER historia de usuario pueda implementarse

**⚠️ CRÍTICO**: No puede comenzar el trabajo de historias de usuario hasta que esta fase esté completa

Ejemplos de tareas fundamentales (ajusta basado en tu proyecto):

- [ ] T004 Configurar esquema de base de datos y framework de migraciones (en INGLÉS)
- [ ] T005 [P] Implementar framework de autenticación/autorización (en INGLÉS)
- [ ] T006 [P] Configurar estructura de enrutamiento y middleware de API (en INGLÉS)
- [ ] T007 Crear modelos/entidades base en los que todas las historias dependen (en INGLÉS)
- [ ] T008 Configurar infraestructura de manejo de errores y logging (en INGLÉS)
- [ ] T009 Configurar gestión de configuración del ambiente (en INGLÉS)

**Checkpoint**: Fundación lista - la implementación de historias de usuario puede comenzar en paralelo

---

## Fase 3: Historia de Usuario 1 - [Título] (Prioridad: P1) 🎯 MVP

**Objetivo**: [Descripción breve de lo que esta historia entrega]

**Prueba Independiente**: [Cómo verificar que esta historia funciona por sí sola]

### Pruebas para Historia de Usuario 1 (OPCIONAL - solo si se solicitan pruebas) ⚠️

> **NOTA: Escribe estas pruebas PRIMERO, asegúrate de que FALLEN antes de la implementación**

- [ ] T010 [P] [HU1] Prueba de contrato para [endpoint] en tests/contract/test_[name].py (en INGLÉS)
- [ ] T011 [P] [HU1] Prueba de integración para [viaje del usuario] en tests/integration/test_[name].py (en INGLÉS)

### Implementación para Historia de Usuario 1

- [ ] T012 [P] [HU1] Crear modelo [Entidad1] en src/models/[entity1].py (en INGLÉS)
- [ ] T013 [P] [HU1] Crear modelo [Entidad2] en src/models/[entity2].py (en INGLÉS)
- [ ] T014 [HU1] Implementar [Servicio] en src/services/[service].py (depende de T012, T013) (en INGLÉS)
- [ ] T015 [HU1] Implementar [endpoint/funcionalidad] en src/[location]/[file].py (en INGLÉS)
- [ ] T016 [HU1] Agregar validación y manejo de errores (en INGLÉS)
- [ ] T017 [HU1] Agregar logging para operaciones de historia de usuario 1 (en INGLÉS)

**Checkpoint**: En este punto, la Historia de Usuario 1 debe estar completamente funcional y testeable independientemente

---

## Fase 4: Historia de Usuario 2 - [Título] (Prioridad: P2)

**Objetivo**: [Descripción breve de lo que esta historia entrega]

**Prueba Independiente**: [Cómo verificar que esta historia funciona por sí sola]

### Pruebas para Historia de Usuario 2 (OPCIONAL - solo si se solicitan pruebas) ⚠️

- [ ] T018 [P] [HU2] Prueba de contrato para [endpoint] en tests/contract/test_[name].py (en INGLÉS)
- [ ] T019 [P] [HU2] Prueba de integración para [viaje del usuario] en tests/integration/test_[name].py (en INGLÉS)

### Implementación para Historia de Usuario 2

- [ ] T020 [P] [HU2] Crear modelo [Entidad] en src/models/[entity].py (en INGLÉS)
- [ ] T021 [HU2] Implementar [Servicio] en src/services/[service].py (en INGLÉS)
- [ ] T022 [HU2] Implementar [endpoint/funcionalidad] en src/[location]/[file].py (en INGLÉS)
- [ ] T023 [HU2] Integrar con componentes de Historia de Usuario 1 (si es necesario) (en INGLÉS)

**Checkpoint**: En este punto, las Historias de Usuario 1 Y 2 deberían funcionar independientemente

---

## Fase 5: Historia de Usuario 3 - [Título] (Prioridad: P3)

**Objetivo**: [Descripción breve de lo que esta historia entrega]

**Prueba Independiente**: [Cómo verificar que esta historia funciona por sí sola]

### Pruebas para Historia de Usuario 3 (OPCIONAL - solo si se solicitan pruebas) ⚠️

- [ ] T024 [P] [HU3] Prueba de contrato para [endpoint] en tests/contract/test_[name].py (en INGLÉS)
- [ ] T025 [P] [HU3] Prueba de integración para [viaje del usuario] en tests/integration/test_[name].py (en INGLÉS)

### Implementación para Historia de Usuario 3

- [ ] T026 [P] [HU3] Crear modelo [Entidad] en src/models/[entity].py (en INGLÉS)
- [ ] T027 [HU3] Implementar [Servicio] en src/services/[service].py (en INGLÉS)
- [ ] T028 [HU3] Implementar [endpoint/funcionalidad] en src/[location]/[file].py (en INGLÉS)

**Checkpoint**: Todas las historias de usuario deberían estar funcionando independientemente

---

[Agrega más fases de historias de usuario según sea necesario, siguiendo el mismo patrón]

---

## Fase N: Pulir y Preocupaciones Transversales

**Propósito**: Mejoras que afectan a múltiples historias de usuario

- [ ] TXXX [P] Actualizaciones de documentación en docs/ (en INGLÉS)
- [ ] TXXX Limpieza de código y refactorización (en INGLÉS)
- [ ] TXXX Optimización de rendimiento en todas las historias (en INGLÉS)
- [ ] TXXX [P] Pruebas unitarias adicionales (si se solicitan) en tests/unit/ (en INGLÉS)
- [ ] TXXX Endurecimiento de seguridad (en INGLÉS)
- [ ] TXXX Ejecutar validación de quickstart.md (en INGLÉS)

---

## Dependencias y Orden de Ejecución

### Dependencias de Fase

- **Configuración (Fase 1)**: Sin dependencias - puede comenzar inmediatamente
- **Fundamental (Fase 2)**: Depende de la finalización de Configuración - BLOQUEA todas las historias de usuario
- **Historias de Usuario (Fase 3+)**: Todas dependen de la finalización de la fase Fundamental
  - Las historias de usuario pueden proceder en paralelo (si hay personal disponible)
  - O secuencialmente en orden de prioridad (P1 → P2 → P3)
- **Pulido (Fase Final)**: Depende de que todas las historias de usuario deseadas estén completas

### Dependencias de Historia de Usuario

- **Historia de Usuario 1 (P1)**: Puede comenzar después de Fundamental (Fase 2) - Sin dependencias de otras historias
- **Historia de Usuario 2 (P2)**: Puede comenzar después de Fundamental (Fase 2) - Puede integrarse con HU1 pero debe ser testeada independientemente
- **Historia de Usuario 3 (P3)**: Puede comenzar después de Fundamental (Fase 2) - Puede integrarse con HU1/HU2 pero debe ser testeada independientemente

### Dentro de Cada Historia de Usuario

- Las pruebas (si se incluyen) DEBEN escribirse y FALLAR antes de la implementación
- Modelos antes de servicios
- Servicios antes de endpoints
- Implementación central antes de integración
- Historia completa antes de pasar a la siguiente prioridad

### Oportunidades Paralelas

- Todas las tareas de Configuración marcadas [P] pueden ejecutarse en paralelo
- Todas las tareas Fundamental marcadas [P] pueden ejecutarse en paralelo (dentro de Fase 2)
- Una vez completada la fase Fundamental, todas las historias de usuario pueden comenzar en paralelo (si la capacidad del equipo lo permite)
- Todas las pruebas de una historia de usuario marcadas [P] pueden ejecutarse en paralelo
- Modelos dentro de una historia marcados [P] pueden ejecutarse en paralelo
- Diferentes historias de usuario pueden ser trabajadas en paralelo por diferentes miembros del equipo

---

## Ejemplo Paralelo: Historia de Usuario 1

```bash
# Lanzar todas las pruebas para Historia de Usuario 1 juntas (si se solicitan pruebas):
Task: "Prueba de contrato para [endpoint] en tests/contract/test_[name].py"
Task: "Prueba de integración para [viaje del usuario] en tests/integration/test_[name].py"

# Lanzar todos los modelos para Historia de Usuario 1 juntos:
Task: "Crear modelo [Entidad1] en src/models/[entity1].py"
Task: "Crear modelo [Entidad2] en src/models/[entity2].py"
```

---

## Estrategia de Implementación

### MVP Primero (Solo Historia de Usuario 1)

1. Completar Fase 1: Configuración
2. Completar Fase 2: Fundamental (CRÍTICO - bloquea todas las historias)
3. Completar Fase 3: Historia de Usuario 1
4. **PARAR y VALIDAR**: Probar Historia de Usuario 1 independientemente
5. Desplegar/demostrar si está lista

### Entrega Incremental

1. Completar Configuración + Fundamental → Fundación lista
2. Agregar Historia de Usuario 1 → Probar independientemente → Desplegar/Demostrar (¡MVP!)
3. Agregar Historia de Usuario 2 → Probar independientemente → Desplegar/Demostrar
4. Agregar Historia de Usuario 3 → Probar independientemente → Desplegar/Demostrar
5. Cada historia agrega valor sin romper historias anteriores

### Estrategia de Equipo Paralelo

Con múltiples desarrolladores:

1. El equipo completa Configuración + Fundamental juntos
2. Una vez completada la fase Fundamental:
   - Desarrollador A: Historia de Usuario 1
   - Desarrollador B: Historia de Usuario 2
   - Desarrollador C: Historia de Usuario 3
3. Las historias se completan e integran independientemente

---

## Notas Importantes

- ⚠️ **INGLÉS EN IMPLEMENTACIÓN**: Todos los nombres de variables, funciones, clases, comentarios y logs DEBEN estar en INGLÉS
- [P] tareas = archivos diferentes, sin dependencias
- [Story] etiqueta mapea la tarea a una historia de usuario específica para trazabilidad
- Cada historia de usuario debe ser completable y testeable independientemente
- Verifica que las pruebas fallen antes de implementar
- Haz commit después de cada tarea o grupo lógico
- Detente en cualquier checkpoint para validar la historia independientemente
- Evita: tareas vagas, conflictos de archivo mismo, dependencias transversales que rompan la independencia
