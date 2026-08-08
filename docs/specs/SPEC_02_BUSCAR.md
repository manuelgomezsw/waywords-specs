# ESPECIFICACIÓN FUNCIONAL: 🔍 BUSCAR

## 1. DESCRIPCIÓN GENERAL

La sección **Buscar** es el corazón del producto. Permite al usuario encontrar citas de su colección personal usando búsqueda inteligente híbrida (keyword + semántica) con soporte para búsqueda por mood/intención.

## 2. OBJETIVO

Permitir que el usuario encuentre la cita exacta que necesita en el momento exacto, mediante búsqueda por estado emocional (mood) o búsqueda textual directa, con resultados relevantes ordenados por intención/contexto.

## 3. FLUJO DE USUARIO

### 3.1 Flujo A: Búsqueda por Mood

```
1. Usuario abre sección "Buscar"
   ↓
2. Ve pregunta: "¿Cómo te sientes hoy?"
   Con opciones emoji: [😊] [😔] [🤔] [💪] [⚡]
   ↓
3. Usuario selecciona emoji (ej: 😔)
   ↓
4. Sistema detecta: "Necesitas algo reconfortante"
   Sistema sugiere categorías:
   [Esperanza] [Superación] [Aceptación] [Sabiduría]
   ↓
5. Usuario selecciona una categoría (ej: "Esperanza")
   ↓
6. Sistema busca en sus citas:
   - Filtra por categoría "Esperanza"
   - Ordena por relevancia semántica
   - Muestra top 5-10 resultados
   ↓
7. Usuario ve Cards con resultados
   ↓
8. [Expandir metadatos] o [Copiar] o [Volver a buscar]
```

### 3.2 Flujo B: Búsqueda Textual Directa

```
1. Usuario abre sección "Buscar"
   ↓
2. Ve Input: "Busca en tus citas..."
   ↓
3. Usuario escribe: "Necesito motivación para empezar a escribir"
   ↓
4. Sistema hace búsqueda en tiempo real (mientras escribe):
   - Búsqueda keyword: palabras clave presentes
   - Búsqueda semántica: significado similar
   - Hybrid ranking: combina ambas
   ↓
5. Resultados aparecen debajo (live search)
   ↓
6. Usuario selecciona o refina búsqueda
   ↓
7. Usuario ve Cards con resultados
   ↓
8. [Expandir metadatos] o [Copiar]
```

### 3.3 Flujo C: Sin Resultados

```
Si búsqueda retorna 0 resultados:
1. Mensaje: "No encontramos citas sobre eso"
2. Sugerencias: "¿Probaste con...?"
   - Palabras alternativas
   - Categorías sugeridas
3. [Volver a Memorizar] (para agregar una)
```

### 3.4 Flujo D: Ver Todas las Citas

```
1. Usuario puede ver botón: [Ver todas mis citas]
2. Muestra todas las citas guardadas
3. Ordenadas por fecha (newest first)
4. Filtro por categoría/emoción
```

## 4. ELEMENTOS UI

### 4.1 Vista Principal

```
┌─────────────────────────────────────────────┐
│ 🔍 BUSCAR                                   │
├─────────────────────────────────────────────┤
│                                             │
│ ¿Cómo te sientes hoy?                       │
│ [😊] [😔] [🤔] [💪] [⚡] [😐]               │
│                                             │
│ ─────────────── O ───────────────────       │
│                                             │
│ 🔍 Busca en tus citas...                    │
│ ┌─────────────────────────────────────────┐ │
│ │ [Input placeholder: "escribir, libertad"]│ │
│ └─────────────────────────────────────────┘ │
│                                             │
│ [Ver todas mis citas]                       │
│                                             │
└─────────────────────────────────────────────┘
```

### 4.2 Después de seleccionar Mood

```
┌─────────────────────────────────────────────┐
│ 😔 Necesitas algo reconfortante             │
├─────────────────────────────────────────────┤
│                                             │
│ Categorías sugeridas:                       │
│ [Esperanza] [Superación] [Aceptación]       │
│ [Sabiduría] [Libertad]                      │
│                                             │
│ ──────────────────────────────────────────── │
│                                             │
│ O refina la búsqueda:                       │
│ ┌─────────────────────────────────────────┐ │
│ │ [Input: busca algo más específico]      │ │
│ └─────────────────────────────────────────┘ │
│                                             │
└─────────────────────────────────────────────┘
```

### 4.3 Resultados - Card Simple

```
┌──────────────────────────────────┐
│ "El cambio es la única           │
│  constante"                      │
│                                  │
│ — Heráclito                      │
│                                  │
│ [📖 Expandir] [📋 Copiar]        │
└──────────────────────────────────┘

┌──────────────────────────────────┐
│ "Lo único permanente es el       │
│  cambio"                         │
│                                  │
│ — Buda                           │
│                                  │
│ [📖 Expandir] [📋 Copiar]        │
└──────────────────────────────────┘
```

### 4.4 Expandir Metadatos

```
┌──────────────────────────────────┐
│ "El cambio es la única           │
│  constante"                      │
│                                  │
│ — Heráclito                      │
│ 📍 Fuente: Libro X               │
│ 🎭 Emoción: Esperanza            │
│ 📚 Categoría: Transformación     │
│ 💡 Intención: Superar resist.    │
│ 🏷️  Palabras: cambio, constancia │
│                                  │
│ [📖 Contraer] [📋 Copiar]        │
└──────────────────────────────────┘
```

## 5. DATOS / CAMPOS

### 5.1 Tabla: quotes (reutilizada)

```sql
{
  id: UUID,
  user_id: UUID,
  content: TEXT,
  author: VARCHAR(255),
  source: VARCHAR(255),
  emotion: VARCHAR(50),
  category: VARCHAR(50),
  intent: VARCHAR(100),
  keywords_summary: TEXT,
  embedding: vector(384),
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP,
  is_active: BOOLEAN
}
```

### 5.2 Tabla: search_preferences (opcional, futuro)

```sql
{
  id: UUID,
  user_id: UUID,
  mood: VARCHAR(50),
  preferred_categories: TEXT[] (array),
  search_frequency: INT,
  created_at: TIMESTAMP
}
```

## 6. ALGORITMO DE BÚSQUEDA

### 6.1 Búsqueda Textual

```
Input: "Necesito motivación para escribir"

1. Tokenizar: [necesito, motivación, escribir]
2. Búsqueda Keyword:
   - Buscar en: content, keywords_summary, category
   - Operador: OR (cualquier palabra)
   - Score: Cantidad de matches
   
3. Búsqueda Semántica:
   - Convertir input a embedding
   - Comparar con embeddings de citas
   - Usar cosine similarity
   - Top 10 por relevancia
   
4. Hybrid Ranking:
   - Score final = (keyword_score * 0.3) + (semantic_score * 0.7)
   - Ordenar descendente
   - Retornar top 10

5. Re-ranking (opcional, futuro):
   - Usar LLM para validar relevancia
   - Filtrar ruido
```

### 6.2 Búsqueda por Mood

```
Mood seleccionado: 😔 (tristeza/desconsuelo)

1. Mapeo Mood → Emociones:
   😔 → [Tristeza, Soledad, Melancolía]
   
2. Búsqueda en DB:
   WHERE emotion IN [Tristeza, Soledad, Melancolía]
   
3. Categorías sugeridas:
   - Extraer categorías de los resultados
   - Ordenar por frecuencia
   - Mostrar top 5
   
4. Si usuario selecciona categoría:
   Filtro adicional: emotion + category
   Retornar citas coincidentes
```

## 7. REGLAS DE NEGOCIO

1. **Búsqueda en tiempo real:** Resultados mientras escribe (debounce 300ms).

2. **Mínimo 2 caracteres:** No buscar con input < 2 chars.

3. **Máximo 10 resultados mostrados:** Paginación después (lazy load).

4. **Prioridad híbrida:** Balancear keyword search + semantic search.

5. **Emoción es sugerencia, no filtro duro:** El usuario puede refinar.

6. **Sin tracking de búsquedas para privacidad:** No guardar historial (MVP).

7. **Búsqueda case-insensitive:** "Cambio" = "cambio" = "CAMBIO".

8. **Caracteres especiales ignorados:** Puntuación no afecta búsqueda.

## 8. ACCIONES / CTAS

| Botón | Acción | Resultado |
|-------|--------|-----------|
| Emoji mood | Selecciona mood | Sugiere categorías |
| Categoría | Filtra por categoría | Muestra resultados |
| Input búsqueda | Escribe | Live search resultados |
| 📖 Expandir | Expande metadatos | Muestra emotion, categoría, intención |
| 📋 Copiar | Copia al clipboard | Toast: "Copiada" |
| Ver todas | Muestra todas citas | Vista lista + filtros |

## 9. ESTADOS

| Estado | Descripción |
|--------|------------|
| **Idle** | Usuario no ha buscado nada |
| **Mood Selected** | Usuario seleccionó emoji |
| **Searching** | Usuario está escribiendo |
| **Results** | Mostrando resultados |
| **No Results** | Búsqueda sin coincidencias |
| **Loading** | Procesando búsqueda |
| **Error** | Error en búsqueda |

## 10. CASOS EDGE

| Caso | Manejo |
|------|--------|
| Usuario tiene 0 citas | Mensaje: "Comienza guardando citas en Memorizar" |
| Búsqueda sin resultados | "No encontramos citas sobre eso" + sugerencias |
| Búsqueda muy común (ej: "de") | Ignorar searches genéricas, sugerir refinamiento |
| Búsqueda muy específica | Mostrar mejor match + "¿Quisiste decir X?" |
| Usuario tiene 100+ citas | Paginación lazy load (10 por página) |
| Embedding no disponible | Fallback a keyword search |

## 11. INTEGRACIONES

- **Backend:** GET /api/quotes/search (keyword + semantic)
- **IA:** Embeddings (Sentence Transformers)
- **DB:** Supabase (PostgreSQL + pgvector)
- **Frontend:** Angular + RxJS (live search with debounce)

## 12. PERFORMANCE

- **Latencia objetivo:** < 1 segundo para 100 citas
- **Latencia aceptable:** 1-2 segundos para 500+ citas
- **Índices necesarios:**
  - `CREATE INDEX ON quotes (user_id, is_active)`
  - `CREATE INDEX ON quotes (category)`
  - `CREATE INDEX ON quotes (emotion)`
  - `CREATE INDEX ON quotes USING ivfflat (embedding vector_cosine_ops)`

## 13. MÉTRICAS DE ÉXITO

- Click-through rate en resultados: > 50%
- Promedio resultados útiles por búsqueda: > 3/10
- Satisfacción usuario (post-search): > 4/5
- Tiempo a primer resultado: < 500ms
- % búsquedas exitosas: > 70%

## 14. NOTAS DE IMPLEMENTACIÓN

- Input búsqueda debe estar prominente en la vista
- Mood selector debe ser visual (emojis grandes)
- Resultados deben scrollear horizontalmente (cards)
- Copiar debe dar feedback visual (toast + icon change)
- Búsqueda semántica requiere embeddings previos de todas las citas
- Considerar caché de resultados populares (futuro)
