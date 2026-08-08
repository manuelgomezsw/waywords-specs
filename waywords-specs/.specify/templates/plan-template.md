# Plan de Implementación: [FUNCIONALIDAD]

**Rama**: `[###-nombre-funcionalidad]` | **Fecha**: [FECHA] | **Especificación**: [enlace]

**Entrada**: Especificación de funcionalidad desde `/specs/[###-nombre-funcionalidad]/spec.md`

**Nota**: Esta plantilla se rellena con el comando `/speckit-plan`; su definición describe el flujo de ejecución.

## Resumen

[Extracto de la especificación de funcionalidad: requisito primario + enfoque técnico de la investigación]

## Contexto Técnico

<!--
  ACCIÓN REQUERIDA: Reemplaza el contenido de esta sección con los detalles técnicos
  del proyecto. La estructura aquí se presenta en capacidad consultiva para guiar
  el proceso de iteración.
-->

**Lenguaje/Versión**: [ej., Python 3.11, Swift 5.9, Rust 1.75 o NECESITA CLARIFICACIÓN]

**Dependencias Principales**: [ej., FastAPI, UIKit, LLVM o NECESITA CLARIFICACIÓN]

**Almacenamiento**: [si es aplicable, ej., PostgreSQL, CoreData, archivos o N/A]

**Pruebas**: [ej., pytest, XCTest, cargo test o NECESITA CLARIFICACIÓN]

**Plataforma Destino**: [ej., servidor Linux, iOS 15+, WASM o NECESITA CLARIFICACIÓN]

**Tipo de Proyecto**: [ej., library/cli/web-service/mobile-app/compiler/desktop-app o NECESITA CLARIFICACIÓN]

**Objetivos de Rendimiento**: [específicos del dominio, ej., 1000 req/s, 10k líneas/seg, 60 fps o NECESITA CLARIFICACIÓN]

**Restricciones**: [específicas del dominio, ej., <200ms p95, <100MB memoria, capacidad sin conexión o NECESITA CLARIFICACIÓN]

**Escala/Alcance**: [específicas del dominio, ej., 10k usuarios, 1M LOC, 50 pantallas o NECESITA CLARIFICACIÓN]

## Verificación de la Constitución

*PUERTA: Debe aprobarse antes de la investigación de Fase 0. Re-verificar después del diseño de Fase 1.*

[Puertas determinadas basadas en archivo de constitución]

## Estructura del Proyecto

### Documentación (esta funcionalidad)

```text
specs/[###-funcionalidad]/
├── plan.md              # Este archivo (salida del comando /speckit-plan)
├── research.md          # Salida de Fase 0 (comando /speckit-plan)
├── data-model.md        # Salida de Fase 1 (comando /speckit-plan)
├── quickstart.md        # Salida de Fase 1 (comando /speckit-plan)
├── contracts/           # Salida de Fase 1 (comando /speckit-plan)
└── tasks.md             # Salida de Fase 2 (comando /speckit-tasks - NO creado por /speckit-plan)
```

### Código Fuente (raíz del repositorio)
<!--
  ACCIÓN REQUERIDA: Reemplaza el árbol placeholder a continuación con el diseño concreto
  para esta funcionalidad. Elimina opciones no utilizadas y expande la estructura elegida con
  caminos reales (ej., apps/admin, packages/algo). El plan entregado debe
  no incluir etiquetas de Opción.
-->

```text
# [ELIMINAR SI NO SE USA] Opción 1: Proyecto único (PREDETERMINADO)
src/
├── models/
├── services/
├── cli/
└── lib/

tests/
├── contract/
├── integration/
└── unit/

# [ELIMINAR SI NO SE USA] Opción 2: Aplicación web (cuando se detectan "frontend" + "backend")
backend/
├── src/
│   ├── models/
│   ├── services/
│   └── api/
└── tests/

frontend/
├── src/
│   ├── components/
│   ├── pages/
│   └── services/
└── tests/

# [ELIMINAR SI NO SE USA] Opción 3: Mobile + API (cuando se detectan "iOS/Android")
api/
└── [mismo que backend arriba]

ios/ o android/
└── [estructura específica de plataforma: módulos de características, flujos de UI, pruebas de plataforma]
```

**Decisión de Estructura**: [Documenta la estructura seleccionada y referencia los
directorios reales capturados arriba]

## Seguimiento de Complejidad

> **Rellena SOLO si la Verificación de Constitución tiene violaciones que deben justificarse**

| Violación | Por Qué Se Necesita | Alternativa Más Simple Rechazada Porque |
|-----------|------------|-------------------------------------|
| [ej., 4to proyecto] | [necesidad actual] | [por qué 3 proyectos insuficientes] |
| [ej., patrón Repository] | [problema específico] | [por qué acceso directo a BD insuficiente] |
