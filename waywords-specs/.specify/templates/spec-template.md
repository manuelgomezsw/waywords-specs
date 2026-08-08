# Especificación de Funcionalidad: [NOMBRE DE LA FUNCIONALIDAD]

**Rama de Funcionalidad**: `[###-nombre-funcionalidad]`

**Creada**: [FECHA]

**Estado**: Borrador

**Entrada**: Descripción del usuario: "$ARGUMENTS"

## Escenarios de Usuario y Pruebas *(obligatorio)*

<!--
  IMPORTANTE: Las historias de usuario deben ser PRIORIZADAS como viajes del usuario ordenados por importancia.
  Cada historia de usuario/viaje debe ser INDEPENDIENTEMENTE TESTEABLE - significa que si implementas SOLO UNA de ellas,
  deberías tener un MVP (Producto Mínimo Viable) que entregue valor.

  Asigna prioridades (P1, P2, P3, etc.) a cada historia, donde P1 es la más crítica.
  Piensa en cada historia como un segmento autónomo de funcionalidad que puede ser:
  - Desarrollado independientemente
  - Testeado independientemente
  - Desplegado independientemente
  - Demostrado a usuarios independientemente
-->

### Historia de Usuario 1 - [Título Breve] (Prioridad: P1)

[Describe este viaje del usuario en lenguaje simple]

**Por qué esta prioridad**: [Explica el valor y por qué tiene este nivel de prioridad]

**Prueba Independiente**: [Describe cómo esto puede ser testeado independientemente - ej., "Puede ser completamente testeado por [acción específica] y entrega [valor específico]"]

**Escenarios de Aceptación**:

1. **Dado** [estado inicial], **Cuando** [acción], **Entonces** [resultado esperado]
2. **Dado** [estado inicial], **Cuando** [acción], **Entonces** [resultado esperado]

---

### Historia de Usuario 2 - [Título Breve] (Prioridad: P2)

[Describe este viaje del usuario en lenguaje simple]

**Por qué esta prioridad**: [Explica el valor y por qué tiene este nivel de prioridad]

**Prueba Independiente**: [Describe cómo esto puede ser testeado independientemente]

**Escenarios de Aceptación**:

1. **Dado** [estado inicial], **Cuando** [acción], **Entonces** [resultado esperado]

---

### Historia de Usuario 3 - [Título Breve] (Prioridad: P3)

[Describe este viaje del usuario en lenguaje simple]

**Por qué esta prioridad**: [Explica el valor y por qué tiene este nivel de prioridad]

**Prueba Independiente**: [Describe cómo esto puede ser testeado independientemente]

**Escenarios de Aceptación**:

1. **Dado** [estado inicial], **Cuando** [acción], **Entonces** [resultado esperado]

---

[Agrega más historias de usuario según sea necesario, cada una con una prioridad asignada]

### Casos Límite

<!--
  ACCIÓN REQUERIDA: El contenido en esta sección representa placeholders.
  Llénalos con los casos límite correctos.
-->

- ¿Qué sucede cuando [condición límite]?
- ¿Cómo maneja el sistema [escenario de error]?

## Requisitos *(obligatorio)*

<!--
  ACCIÓN REQUERIDA: El contenido en esta sección representa placeholders.
  Llénalos con los requisitos funcionales correctos.
-->

### Requisitos Funcionales

- **RF-001**: El sistema DEBE [capacidad específica, ej., "permitir que los usuarios creen cuentas"]
- **RF-002**: El sistema DEBE [capacidad específica, ej., "validar direcciones de correo electrónico"]
- **RF-003**: Los usuarios DEBEN poder [interacción clave, ej., "restablecer su contraseña"]
- **RF-004**: El sistema DEBE [requisito de datos, ej., "persistir preferencias del usuario"]
- **RF-005**: El sistema DEBE [comportamiento, ej., "registrar todos los eventos de seguridad"]

*Ejemplo de marcar requisitos poco claros:*

- **RF-006**: El sistema DEBE autenticar usuarios a través de [NECESITA CLARIFICACIÓN: método de autenticación no especificado - correo/contraseña, SSO, OAuth?]
- **RF-007**: El sistema DEBE retener datos del usuario durante [NECESITA CLARIFICACIÓN: período de retención no especificado]

### Entidades Clave *(incluir si la funcionalidad involucra datos)*

- **[Entidad 1]**: [Qué representa, atributos clave sin implementación]
- **[Entidad 2]**: [Qué representa, relaciones con otras entidades]

## Criterios de Éxito *(obligatorio)*

<!--
  ACCIÓN REQUERIDA: Define criterios de éxito medibles.
  Estos deben ser agnósticos de tecnología y medibles.
-->

### Resultados Medibles

- **CE-001**: [Métrica medible, ej., "Los usuarios pueden completar la creación de cuenta en menos de 2 minutos"]
- **CE-002**: [Métrica medible, ej., "El sistema maneja 1000 usuarios concurrentes sin degradación"]
- **CE-003**: [Métrica de satisfacción del usuario, ej., "90% de usuarios completan exitosamente la tarea principal en el primer intento"]
- **CE-004**: [Métrica de negocio, ej., "Reducir tickets de soporte relacionados con [X] en 50%"]

## Supuestos

<!--
  ACCIÓN REQUERIDA: El contenido en esta sección representa placeholders.
  Llénalos con los supuestos correctos basados en valores por defecto razonables
  elegidos cuando la descripción de la funcionalidad no especificó ciertos detalles.
-->

- [Supuesto sobre usuarios objetivo, ej., "Los usuarios tienen conectividad a internet estable"]
- [Supuesto sobre límites de alcance, ej., "El soporte móvil está fuera de alcance para v1"]
- [Supuesto sobre datos/ambiente, ej., "El sistema de autenticación existente será reutilizado"]
- [Dependencia en sistema/servicio existente, ej., "Requiere acceso a la API de perfil de usuario existente"]
