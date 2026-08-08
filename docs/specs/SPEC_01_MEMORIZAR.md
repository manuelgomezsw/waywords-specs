# ESPECIFICACIÓN FUNCIONAL: 🧠 MEMORIZAR

## 1. DESCRIPCIÓN GENERAL

La sección **Memorizar** es el punto de entrada principal para que el usuario guarde nuevas citas/frases que desea recordar. Es la herramienta de captura rápida con enriquecimiento inteligente posterior.

## 2. OBJETIVO

Permitir que el usuario capture rápidamente una frase/cita sin fricción, con opción de agregar contexto que ayude al sistema a categorizar y hacer búsquedas inteligentes después.

## 3. FLUJO DE USUARIO

### 3.1 Flujo Principal

```
1. Usuario abre sección "Memorizar"
   ↓
2. Ve Input: "Escribe o pega la frase"
   ↓
3. Usuario ingresa: "El cambio es la única constante"
   ↓
4. Input: "¿Quién lo dijo? (Autor/Fuente)"
   ↓
5. Usuario ingresa: "Heráclito"
   ↓
6. [Botón: GUARDAR]
   ↓
7. ✅ Guardada (Toast confirmation)
   ↓
8. Espera 1-2 segundos
   ↓
9. Modal: "¿Quieres agregar contexto?"
   ├─ ¿Qué te movió? [😊 Esperanza / 😔 Tristeza / 🤔 Reflexión / 💡 Inspiración]
   ├─ ¿Sobre qué es? [Dropdown: Transformación / Sabiduría / Motivación / ...]
   ├─ [Botón: GUARDAR CONTEXTO]
   └─ [Botón: AHORA NO, GRACIAS]
   ↓
10a. Si presiona "GUARDAR CONTEXTO" → Guarda contexto + cierra
10b. Si presiona "AHORA NO" → IA INFIERE automáticamente en background + cierra
   ↓
11. Usuario vuelve a vista principal de Memorizar (lista vacía o lista de citas)
```

### 3.2 Flujo Alternativo - Cita Muy Larga

```
Si la cita ingresada tiene > 500 caracteres:
1. Sistema muestra advertencia (opcional):
   "Cita muy larga, ¿seguro que es la correcta?"
2. Usuario confirma o edita
3. Continúa flujo normal
```

### 3.3 Flujo Edge - Usuario Cancela

```
Si el usuario cancela en paso 9 (Modal de contexto):
1. La cita ya fue guardada (no se pierde)
2. Modal se cierra
3. IA aun así INFIERE contexto en background
4. Usuario verá contexto inferido cuando busque
```

## 4. ELEMENTOS UI

### 4.1 Sección Principal

```
┌─────────────────────────────────────────┐
│ 🧠 MEMORIZAR                            │
├─────────────────────────────────────────┤
│                                         │
│ 📝 Escribe o pega la frase              │
│ ┌─────────────────────────────────────┐ │
│ │                                     │ │
│ │ [Multi-line textarea]               │ │
│ │                                     │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ 👤 ¿Quién lo dijo?                     │
│ ┌─────────────────────────────────────┐ │
│ │ [Input: Autor/Fuente]               │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ 📍 Donde lo encontraste (Opcional)     │
│ ┌─────────────────────────────────────┐ │
│ │ [Input: Libro, Artículo, etc.]      │ │
│ └─────────────────────────────────────┘ │
│                                         │
│                   [GUARDAR]             │
│                                         │
└─────────────────────────────────────────┘
```

### 4.2 Modal - Agregar Contexto

```
┌─────────────────────────────────────────┐
│ ¿Quieres agregar contexto?              │
├─────────────────────────────────────────┤
│                                         │
│ ¿Qué te movió?                          │
│ ┌─────────────────────────────────────┐ │
│ │ 😊 Esperanza  🤔 Reflexión         │ │
│ │ 😔 Tristeza   💡 Inspiración       │ │
│ │ 💪 Motivación ⚡ Adrenalina         │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ ¿Sobre qué es?                          │
│ ┌─────────────────────────────────────┐ │
│ │ [Dropdown]                          │ │
│ │ - Transformación                    │ │
│ │ - Sabiduría                         │ │
│ │ - Motivación                        │ │
│ │ - Relaciones                        │ │
│ │ - Libertad                          │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ [GUARDAR CONTEXTO]  [AHORA NO]          │
│                                         │
└─────────────────────────────────────────┘
```

## 5. DATOS / CAMPOS

### 5.1 Tabla: quotes

```sql
{
  id: UUID (PK),
  user_id: UUID (FK),
  content: TEXT NOT NULL (la cita),
  author: VARCHAR(255),
  source: VARCHAR(255) (libro, artículo, etc),
  
  -- Contexto (opcional en captura, requerido después)
  emotion: VARCHAR(50) (nullable en captura),
  category: VARCHAR(50) (nullable en captura),
  
  -- IA generado
  intent: VARCHAR(100) (nullable, inferido por IA),
  keywords_summary: TEXT (nullable, inferido por IA),
  embedding: vector(384) (nullable, generado por IA),
  
  -- Metadata
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP,
  is_active: BOOLEAN DEFAULT true
}
```

## 6. REGLAS DE NEGOCIO

1. **Captura rápida:** El usuario debe poder guardar en < 10 segundos sin agregar contexto.

2. **Contexto opcional:** Si no agrega contexto, IA INFIERE automáticamente.

3. **IA silenciosa:** El usuario NO es notificado que IA infirió datos, lo descubre al buscar.

4. **Validación mínima:**
   - Cita: Requerida, mín 10 caracteres, máx 1000 caracteres
   - Autor: Opcional pero recomendado
   - Fuente: Opcional

5. **Duplicados:** Sistema advierte si intenta guardar la misma cita 2 veces.

6. **Lenguaje:** Soporta múltiples idiomas (inferencia automática).

## 7. ACCIONES / CTAS

| Botón | Acción | Destino |
|-------|--------|---------|
| GUARDAR | Valida y guarda cita | Toast + Modal contexto |
| GUARDAR CONTEXTO | Guarda contexto + embedding | Vuelve a Memorizar |
| AHORA NO | Cierra modal, IA infiere | Vuelve a Memorizar |
| LIMPIAR | Borra campos | Input vacío |

## 8. ESTADOS

| Estado | Descripción |
|--------|------------|
| **Empty** | Sin contexto (recién capturado, usuario omitió paso) |
| **Contextualizado** | Con contexto completo (usuario lo agregó) |
| **Inferido** | Contexto generado por IA |
| **Confirmado** | Usuario vio y confirmó contexto |

## 9. CASOS EDGE

| Caso | Manejo |
|------|--------|
| Usuario intenta guardar cita vacía | Botón GUARDAR deshabilitado |
| Cita muy larga (>1000 chars) | Advertencia, permite continuar |
| Usuario intenta guardar cita duplicada | Toast: "Ya tienes esta cita guardada" |
| Conexión falla al guardar | Toast error + retry automático |
| Usuario cierra modal sin responder | Cita se guardó, contexto se infiere |
| Autor desconocido | Campo opcional, "Anónimo" por defecto |

## 10. INTEGRACIONES

- **Backend:** POST /api/quotes/create
- **IA:** Claude API (async, batch tagging inicial)
- **Embeddings:** Sentence Transformers (local o API)
- **DB:** Supabase PostgreSQL

## 11. MÉTRICAS DE ÉXITO

- Tiempo promedio de captura: < 30 segundos
- % de usuarios que agregan contexto: > 20%
- % de usuarios que retornan a Memorizar: > 60%
- Satisfacción (feedback): > 4/5

## 12. NOTAS DE IMPLEMENTACIÓN

- Modal de contexto debe aparecer DESPUÉS de guardado exitoso (no antes)
- Input debe tener autocompletado de autores conocidos
- Textarea debe auto-crecer según contenido (max 500px altura)
- Validación debe ser en client-side (sin latencia)
- IA inference debe ser asincrónico (no bloquea UI)
