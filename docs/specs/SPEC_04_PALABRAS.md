# ESPECIFICACIÓN FUNCIONAL: 📚 PALABRAS

## 1. DESCRIPCIÓN GENERAL

La sección **Palabras** es un diccionario personal donde el usuario guarda palabras nuevas que aprende durante sus lecturas, junto con su significado y contexto emocional/temático. Funciona como herramienta de enriquecimiento de vocabulario y preservación de memoria.

## 2. OBJETIVO

Permitir que el usuario capture y organice palabras nuevas encontradas en sus lecturas, con sus significados y contextos, facilitando memorización y aprendizaje a través de flashcards y búsqueda.

## 3. FLUJO DE USUARIO

### 3.1 Flujo Principal - Agregar Palabra

```
1. Usuario abre sección "Palabras"
   ↓
2. Ve su colección de palabras (vacía al principio)
   ↓
3. Botón: [+ Agregar palabra]
   ↓
4. Form:
   - Palabra: [Input] "Nostalgia"
   - Significado: [Textarea] "Tristeza melancólica originada..."
   - ¿Por qué la recuerdas? (Opcional) [Textarea]
   ↓
5. Usuario completa y presiona [GUARDAR]
   ↓
6. ✅ Palabra guardada
   ↓
7. Modal (1-2 segundos): "¿Quieres agregar contexto?"
   ├─ Emoción: [😊😔🤔💡]
   ├─ Categoría: [Sentimientos/Conceptos/Sabiduría/...]
   └─ [Guardar contexto] o [Ahora no, gracias]
   ↓
8. Palabra aparece en la colección (cards)
```

### 3.2 Flujo - Ver Palabra Completa

```
1. Usuario en vista de cards (flashcards)
   ↓
2. Ve card con palabra truncada:
   ┌──────────────┐
   │ Nostalgia    │
   │              │
   │ Tristeza...  │
   │ [Ver más]    │
   │              │
   │ [📖 Info]    │
   └──────────────┘
   ↓
3. Presiona [Ver más]
   ↓
4. Se expande y muestra definición completa
```

### 3.3 Flujo - Ver Metadata

```
1. Usuario presiona [📖 Info] en card
   ↓
2. Card se expande:
   - Palabra: Nostalgia
   - Definición completa
   - 🎭 Emoción: Tristeza
   - 📚 Categoría: Sentimientos
   - 📝 Por qué: "Describe esa sensación..."
   ↓
3. Botones: [Copiar] [Editar] [Eliminar]
```

### 3.4 Flujo - Editar Palabra

```
1. Usuario en metadata expandida
   ↓
2. Presiona [Editar]
   ↓
3. Form se abre en modo edición
   ↓
4. Usuario modifica campos
   ↓
5. Presiona [GUARDAR CAMBIOS]
   ↓
6. Palabra se actualiza
   ↓
7. Toast: "✅ Actualizada"
```

### 3.5 Flujo - Buscar Palabras

```
1. Usuario en vista de palabras
   ↓
2. Input: [🔍 Busca una palabra...]
   ↓
3. Usuario escribe: "tris"
   ↓
4. Filtro en tiempo real (keyword search):
   - Busca en palabra
   - Busca en definición
   - Retorna coincidencias
   ↓
5. Cards se filtran dinámicamente
```

### 3.6 Flujo - Filtrar por Categoría

```
1. Usuario en vista de palabras
   ↓
2. Botones de filtro: [Todos] [Sentimientos] [Conceptos] [Sabiduría]
   ↓
3. Usuario selecciona categoría
   ↓
4. Cards se filtran automático
   ↓
5. Contador: "7 palabras en Sentimientos"
```

### 3.7 Flujo - Eliminar Palabra

```
1. Usuario en metadata expandida
   ↓
2. Presiona [Eliminar]
   ↓
3. Confirmación: "¿Eliminar esta palabra? No se puede deshacer"
   ↓
4. Usuario confirma
   ↓
5. Palabra eliminada (soft delete)
   ↓
6. Toast: "Palabra eliminada"
```

## 4. ELEMENTOS UI

### 4.1 Vista Principal

```
┌─────────────────────────────────────────┐
│ 📚 PALABRAS                             │
├─────────────────────────────────────────┤
│                                         │
│ [+ Agregar palabra]                     │
│                                         │
│ 🔍 Busca una palabra...                 │
│ ┌─────────────────────────────────────┐ │
│ │ [Input]                             │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ Filtrar por categoría:                  │
│ [Todos] [Sentimientos] [Conceptos]     │
│ [Sabiduría] [Más]                      │
│                                         │
│ 7 palabras encontradas                  │
│                                         │
└─────────────────────────────────────────┘
```

### 4.2 Cards de Palabras (Flashcards)

```
VISTA NORMAL:

┌──────────────────────────┐
│ Nostalgia                │
│                          │
│ Tristeza melancólica     │
│ originada por el         │
│ recuerdo de una dicha    │
│ perdida...               │
│ [Ver más]                │
│                          │
│              [📖 Info]   │
└──────────────────────────┘

AL PRESIONAR [Ver más]:

┌──────────────────────────┐
│ Nostalgia                │
│                          │
│ Tristeza melancólica     │
│ originada por el recuerdo│
│ de una dicha perdida que │
│ ya no puede volver.      │
│ Sensación de vacío y     │
│ tristeza por algo que    │
│ pasó y no volverá.       │
│                          │
│              [📖 Info]   │
└──────────────────────────┘

AL PRESIONAR [📖 Info]:

┌──────────────────────────┐
│ Nostalgia                │
│                          │
│ [Definición completa]    │
│                          │
│ 🎭 Emoción: Tristeza     │
│ 📚 Categoría: Sentimient.│
│ 📝 Por qué:              │
│    "Describe esa        │
│    sensación cuando     │
│    termina un viaje"    │
│                          │
│ [Copiar] [Editar] [❌]   │
└──────────────────────────┘
```

### 4.3 Form - Agregar/Editar Palabra

```
┌─────────────────────────────────────────┐
│ Agregar palabra                         │
├─────────────────────────────────────────┤
│                                         │
│ Palabra *                               │
│ ┌─────────────────────────────────────┐ │
│ │ Nostalgia                           │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ Significado *                           │
│ ┌─────────────────────────────────────┐ │
│ │ Tristeza melancólica originada      │ │
│ │ por el recuerdo de una dicha        │ │
│ │ perdida...                          │ │
│ │                                     │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ ¿Por qué la recuerdas? (Opcional)      │
│ ┌─────────────────────────────────────┐ │
│ │ Describe esa sensación cuando      │ │
│ │ termina un viaje y no quieres que  │ │
│ │ termine...                          │ │
│ └─────────────────────────────────────┘ │
│                                         │
│              [GUARDAR]                  │
│                                         │
└─────────────────────────────────────────┘
```

### 4.4 Modal - Agregar Contexto

```
┌─────────────────────────────────────────┐
│ ¿Quieres agregar contexto?              │
├─────────────────────────────────────────┤
│                                         │
│ ¿Qué emoción representa?                │
│ ┌─────────────────────────────────────┐ │
│ │ 😊 Alegría  🤔 Reflexión           │ │
│ │ 😔 Tristeza 💡 Inspiración         │ │
│ │ 💪 Fuerza   ❤️  Amor              │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ Categoría                               │
│ ┌─────────────────────────────────────┐ │
│ │ [Dropdown]                          │ │
│ │ - Sentimientos                      │ │
│ │ - Conceptos                         │ │
│ │ - Sabiduría                         │ │
│ │ - Filosofía                         │ │
│ │ - Literatura                        │ │
│ └─────────────────────────────────────┘ │
│                                         │
│ [GUARDAR CONTEXTO]  [AHORA NO]          │
│                                         │
└─────────────────────────────────────────┘
```

## 5. DATOS / CAMPOS

### 5.1 Tabla: words

```sql
{
  id: UUID (PK),
  user_id: UUID (FK),
  word: VARCHAR(255) NOT NULL,
  definition: TEXT NOT NULL,
  context: TEXT (nullable, "por qué la recuerdas"),
  
  -- Metadata
  emotion: VARCHAR(50) (nullable),
  category: VARCHAR(50) (nullable),
  
  -- Búsqueda
  search_keywords: TEXT (para búsqueda híbrida)
  
  -- Timestamps
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP,
  is_active: BOOLEAN DEFAULT true,
  
  UNIQUE(user_id, word) -- No duplicados para el usuario
}
```

## 6. CATEGORÍAS PREDEFINIDAS

Sistema sugiere pero usuario puede crear custom:
- Sentimientos
- Conceptos
- Sabiduría
- Filosofía
- Literatura
- Naturaleza
- Relaciones
- Creatividad
- Identidad
- Temporalidad
- Otras

## 7. REGLAS DE NEGOCIO

1. **Palabra única por usuario:** No puede guardar la misma palabra 2 veces.

2. **Significado obligatorio:** Mínimo 10 caracteres.

3. **Palabra obligatoria:** 1-50 caracteres, solo letras y guion.

4. **Contexto opcional:** Pero recomendado (max 500 chars).

5. **Categoría sugerida:** Si no selecciona, IA puede inferir (futuro).

6. **Búsqueda case-insensitive:** "Nostalgia" = "nostalgia".

7. **Orden default:** Últimas agregadas primero (newest first).

8. **Máximo 1000 palabras:** Límite soft por usuario (puede ser premium después).

9. **Soft delete:** Eliminar marca is_active = false.

10. **Edición libre:** Puede editar definición/contexto sin límite.

## 8. ACCIONES / CTAS

| Botón | Acción | Resultado |
|-------|--------|-----------|
| + Agregar palabra | Abre form | Página form |
| GUARDAR | Valida y guarda | Cards actualizada + Modal contexto |
| GUARDAR CONTEXTO | Guarda metadata | Card con contexto |
| AHORA NO | Cierra modal | IA infiere (silencioso) |
| Ver más | Expande definición | Card se expande |
| 📖 Info | Expande metadata | Metadata visible |
| Copiar | Copia palabra al clipboard | Toast: "Copiada" |
| Editar | Abre form en edición | Form pre-llenado |
| Eliminar | Soft delete | Card desaparece |
| Buscar | Filtra en tiempo real | Live filtering |
| Filtrar | Filtra por categoría | Cards filtradas |

## 9. ESTADOS

| Estado | Descripción |
|--------|------------|
| **New** | Recién agregada |
| **Contextualized** | Con emoción + categoría |
| **Searching** | Usuario filtrando |
| **Filtered** | Resultado de búsqueda |
| **Editing** | En edición |
| **Saving** | Guardando cambios |

## 10. CASOS EDGE

| Caso | Manejo |
|------|--------|
| Usuario intenta agregar palabra duplicada | Toast: "Ya tienes esta palabra" |
| Definición muy larga (>1000 chars) | Acepta pero muestra truncada (Ver más) |
| Usuario no agrega contexto | IA puede inferir emoción/categoría (futuro) |
| Busca palabra que no existe | "No encontramos esa palabra" |
| Categoría no existe | Permite crear custom (futuro) |
| 0 palabras guardadas | Mensaje: "Comienza guardando palabras" |
| Elimina palabra importante | Soft delete (recuperable en futuro) |
| Pega palabra en otro idioma | Sistema detecta idioma, acepta |

## 11. INTEGRACIONES

- **Backend:** POST/PUT/DELETE /api/words
- **DB:** Supabase PostgreSQL
- **Búsqueda:** Keyword matching en frontend + backend
- **IA (Futuro):** Inferencia de emoción/categoría con Claude

## 12. PERFORMANCE

- **Latencia búsqueda:** < 300ms para 500 palabras
- **Cards render:** < 500ms para 100 words
- **Índices:**
  - `CREATE INDEX ON words (user_id, is_active)`
  - `CREATE INDEX ON words (category)`
  - `CREATE INDEX ON words (emotion)`

## 13. MÉTRICAS DE ÉXITO

- Promedio palabras guardadas por usuario: > 10
- % palabras con contexto completado: > 40%
- % usuarios que buscan/filtran: > 50%
- Satisfacción usuario: > 4/5
- Retención (usuarios activos diarios): > 30%

## 14. NOTAS DE IMPLEMENTACIÓN

- Cards deben ser scrolleables horizontalmente en mobile
- Búsqueda debe tener debounce 300ms
- Truncado de definición: primera línea + "..." o primeros 100 chars
- Campos de form pueden tener validación en cliente
- Copiar debe dar feedback visual inmediato
- Considerar futura integración con diccionario online (Oxford, RAE)
- Historial de palabras eliminadas (para recuperación)
- Posible spaced repetition para memorización (futuro premium)
