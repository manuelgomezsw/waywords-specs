# 🏛️ QUALITY ATTRIBUTES & ARCHITECTURAL DRIVERS - WAYWORDS

## 1. PERFORMANCE

**Atributos críticos:**

| Métrica | Target | Contexto |
|---|---|---|
| **Captura End-to-End (User)** | < 30 segundos | Incluye tiempo usuario escribiendo + decisiones |
| **Captura Backend** | < 500ms | Validar + guardar + IA inference async |
| **Latencia Búsqueda (100 citas)** | < 1 segundo | Hybrid search con embeddings |
| **Latencia Búsqueda (500+ citas)** | 1-2 segundos | Aceptable con índices IVFFLAT |
| **Render Cards (100 palabras)** | < 500ms | Frontend rendering |
| **Búsqueda Palabras** | < 300ms | Keyword indexing |
| **Live Search debounce** | 300ms | No spam backend |

**Drivers arquitectónicos:**
```
✓ Embeddings locales (Sentence Transformers) → sin API latency
✓ pgvector IVFFLAT indexes en BD
✓ Frontend caching de búsquedas recientes
✓ Auto-save no-blocking (background async)
✓ Lazy load en resultados (max 10 por página)
✓ IA inference en background (user no espera)
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - Quick capture mínimo contexto requerido
  - Auto-save async, IA inference background
  - Response debe ser < 500ms
  - User ve feedback en < 3s

- **Buscar:** 
  - Hybrid ranking precomputado
  - Índices optimizados para user_id + category + emotion
  - IVFFLAT para vector search
  - Debounce 300ms en input

- **Reflexiones:** 
  - Auto-save cada 10s sin bloquear editor
  - Split preview actualiza en tiempo real
  - Markdown parsing client-side (no backend)

- **Palabras:** 
  - Keyword indexing local
  - Debounce 300ms en búsqueda
  - Cards render < 500ms para 100 items

---

## 2. USABILITY & UX

**Atributos críticos:**
- 🎯 Captura intuitiva: mínimo contexto obligatorio
- 🎯 Feedback visual inmediato: copy, auto-save, estados claros
- 🎯 Mood-driven discovery: alternativa emocional a búsqueda keyword
- 🎯 No requiere tutorial: interfaz autodescriptiva
- 🎯 IA invisible: usuario descubre inferencias al buscar

**Drivers arquitectónicos:**
```
✓ Modal context opcional (no obligatorio en capture)
✓ Doble path búsqueda (mood emoji + textual directo)
✓ Toast feedback para cada acción
✓ Split view en Reflexiones (editor + preview simultáneo)
✓ Cards simples con expand progresivo (definición truncada)
✓ Emoji como primers visuales (no text dense)
✓ Minimalismo: contenido es protagonista
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - Quick capture sin contexto → IA infiere silenciosamente
  - Context modal aparece DESPUÉS de guardar
  - Toast: "Guardada. Agregaremos contexto cuando busques"

- **Buscar:** 
  - ¿Cómo te sientes? → Emojis grandes
  - Selecciona mood → Sugiere categorías
  - O busca directo por texto
  - Ambos paths llevan a mismo resultado

- **Reflexiones:** 
  - Auto-save visible pero no intrusivo (pequeño toast)
  - Split view lado a lado
  - Markdown syntax highlighting básico

- **Palabras:** 
  - Flashcard collapse: palabra → definición truncada
  - Ver más → definición completa
  - Info button → metadata expandible

---

## 3. PRIVACY & SECURITY

**Atributos críticos:**
- 🔐 Colección personal: datos NUNCA públicos por defecto
- 🔐 No es social: sin sharing automático, sin network effects
- 🔐 Datos propios: usuario es dueño absoluto
- 🔐 No tracking búsquedas: historial no guardado (MVP)
- 🔐 Sanitización HTML: no inyecciones en Reflexiones

**Drivers arquitectónicos:**
```
✓ Modelo de datos: user_id en TODAS las queries (row-level security)
✓ Soft delete everywhere (nunca borra físicamente)
✓ Markdown-only en Reflexiones (no HTML crudo)
✓ Búsquedas no persistidas
✓ URLs públicas SOLO si usuario publica explícitamente
✓ Citas/Palabras privadas por defecto
✓ RLS (Row Level Security) en Supabase
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - is_active flag
  - Nunca se muestra en feed público
  - Soft delete si usuario elimina

- **Buscar:** 
  - SIEMPRE filtro user_id en queries
  - Usuario SOLO ve sus resultados
  - No hay búsqueda global

- **Reflexiones:** 
  - Draft: privada (solo usuario)
  - Published: URL pública amigable (quotes.com/@user/slug)
  - Puede despublicar en cualquier momento

- **Palabras:** 
  - Totalmente privada
  - Nunca expuesta a otros usuarios
  - Soft delete recuperable futuro

---

## 4. MAINTAINABILITY & CLARITY

**Atributos críticos:**
- 🔧 Código predecible: Clean Architecture (repo/service/handler)
- 🔧 IA sin sorpresas: inference debe ser replicable y auditable
- 🔧 Schemas documentados: cada tabla con propósito claro
- 🔧 Tests end-to-end: validar flujos completos
- 🔧 Specs ejecutables: specs = guía implementación

**Drivers arquitectónicos:**
```
✓ Go + Gin backend (ligero, tipado, performance)
✓ Angular 19 frontend (standalone components, signals)
✓ Repository pattern en backend
✓ Service layer para lógica business
✓ IA pipeline documentado (embeddings + tagging)
✓ DB migrations versionadas
✓ API contracts documentados (OpenAPI)
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - Service layer para IA inference
  - Validación centralizada (no duplicar lógica)
  - Handler HTTP simple

- **Buscar:** 
  - Hybrid algo explícito en code
  - Constants: 0.3 keyword, 0.7 semantic
  - Unit tests para ranking

- **Reflexiones:** 
  - Markdown parser aislado
  - Slug generation determinística y testeable
  - Auto-save logic centralizado

- **Palabras:** 
  - CRUD simple + validation en service
  - Category enum bien definido
  - Search logic isolated

---

## 5. RELIABILITY & CONSISTENCY

**Atributos críticos:**
- ✅ Idempotencia: una acción = un estado (no duplicados)
- ✅ Durabilidad: auto-save = garantizado guardado
- ✅ Transacciones: cita guardada = metadata + embedding JUNTOS
- ✅ Fallback graceful: si embedding falla, keyword search funciona

**Drivers arquitectónicos:**
```
✓ DB transactions para operaciones críticas
✓ Unique constraints (user_id, word), (user_id, slug)
✓ UPSERT para auto-save (no duplicados)
✓ Embedding generation async pero validado
✓ Circuit breaker para IA calls (timeout, retry)
✓ Error handling explícito (no panic)
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - Validar duplicados ANTES de guardar
  - Transacción: insert quote + generate embedding juntos
  - Retry logic si embedding falla

- **Buscar:** 
  - Si embedding no disponible → fallback keyword
  - Graceful degradation
  - Caché de resultados si BD lenta

- **Reflexiones:** 
  - Auto-save con retry logic
  - Nunca pierde draft
  - Slug uniqueness garantizado

- **Palabras:** 
  - Unique constraint a BD level
  - Validación de palabra antes de insert
  - Soft delete reversible

---

## 6. SCALABILITY (MVP → FUTURO)

**Atributos críticos:**
- 📈 Personal collection model: crece O(n) por usuario, no O(n²)
- 📈 Batch inference: IA tagging en background, no realtime
- 📈 Índices smart: evitar full scans
- 📈 Stateless backend: escala horizontalmente

**Drivers arquitectónicos:**
```
✓ Embeddings pre-computed (no cálculo en query time)
✓ Batch IA processing (scheduled, off-peak)
✓ Índices: user_id + is_active, category, emotion, embedding IVFFLAT
✓ Connection pooling en BD
✓ Stateless handlers (no session state en memoria)
✓ CDN para reflexiones publicadas (futuro)
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - Embedding generation async (queue system)
  - Batch processing de citas sin embedding
  - Scheduled job: noche, no peak hours

- **Buscar:** 
  - IVFFLAT index > brute force vector search
  - Multi-index queries optimizadas
  - Prepared statements (no SQL injection)

- **Reflexiones:** 
  - Slug indexing para lookups rápidos
  - Reflexiones publicadas en separate table (indexada)

- **Palabras:** 
  - Categorical indexes
  - Search keywords indexed
  - No N+1 queries

---

## 7. PRODUCT CLARITY

**Atributos críticos:**
- 💡 No es social network: esto NO es Twitter/Medium
- 💡 Es herramienta personal: individual reflection + search
- 💡 IA es soporte, no protagonista: silenciosa, inferida
- 💡 Minimalismo: contenido > branding > features

**Drivers arquitectónicos:**
```
✓ Sin public feeds o trending (MVP)
✓ Sin followers/following
✓ Sin likes/shares en MVP
✓ Reflexiones: URL amigable pero NO indexada (robots.txt)
✓ IA tagging: transparencia en UX (usuario ve inferencias)
✓ No hay notificaciones de otros usuarios (MVP)
```

**Impacto por funcionalidad:**

- **Memorizar:** 
  - No tiene flag "public", solo "is_active"
  - Solo owner ve su colección

- **Buscar:** 
  - Resultados SOLO de tu colección personal
  - No hay "trending searches" o "popular quotes"

- **Reflexiones:** 
  - Published = visible via URL directo
  - No aparece en "Discover" o "Trending"
  - robots.txt bloquea indexación (MVP)

- **Palabras:** 
  - Totalmente personal, cero compartir
  - No hay "word of the day" o leaderboards

---

## 📋 TABLA RESUMEN: Quality Attributes → Funcionalidad

| Quality Attribute | Memorizar | Buscar | Reflexiones | Palabras |
|---|---|---|---|---|
| **Performance** | <30s E2E, <500ms backend | <1s, IVFFLAT index | Async auto-save 10s | <300ms keyword |
| **Usability** | Quick context-optional | Mood emoji + text paths | Split preview | Flashcard collapse |
| **Privacy** | Personal-only, soft delete | user_id filter always | Draft/Publish control | Never shared |
| **Maintainability** | IA inference auditable | Hybrid algo explicit | Markdown isolated | CRUD simple |
| **Reliability** | Duplicate check | Fallback keyword | Retry on save | Unique constraint DB |
| **Scalability** | Batch embeddings async | IVFFLAT + indexes | Slug index | Categorical index |
| **Product Clarity** | Not social, personal only | Semantic intent, no trending | Not TikTok, no discover | Personal vocab |

---

## 🎯 KEY ARCHITECTURAL DECISIONS & RATIONALE

| Decisión | Qué | Por qué | Impacto |
|---|---|---|---|
| **Local embeddings** | Sentence Transformers (no API) | Faster, cheaper, no latency spikes | Performance + cost |
| **Hybrid search** | 30% keyword + 70% semantic | Balance precision + recall, user intent | Relevancia resultados |
| **Auto-save async** | 10s interval, non-blocking | User nunca espera, reliability via transactions | UX + reliability |
| **IA silent inference** | Inference en background, discover en search | Magic moment, not intrusive, fast capture | UX delight |
| **Soft delete everywhere** | Never physically delete, just is_active=false | Privacy + compliance + recovery path | Data safety |
| **Personal collection model** | No sharing MVP, user_id on all queries | Simplifica auth, privacy, data governance | Seguridad + simplicity |
| **Markdown-only Reflexiones** | No HTML, sanitized | Security (no injection), performance | Safety |
| **Stateless backend** | No session state, just JWT | Escala horizontalmente, no sticky sessions | Scalability |

---

## 📝 DETALLES TÉCNICOS

### Performance Breakdown: Memorizar

```
USER ACTION TIMELINE (30s target):
│
├─ 0-15s: User escribir cita (thinking + typing)
├─ 15-20s: User escribir autor
├─ 20-22s: Submit button (form validation < 100ms)
├─ 22-23s: Backend guarda (< 500ms)
│          ├─ Validate duplicates: < 50ms
│          ├─ Insert quote: < 100ms
│          └─ Queue IA inference: < 100ms (non-blocking)
├─ 23-25s: Toast feedback (instant)
└─ 25-30s: Optional context modal (if user wants)

BACKEND ASYNC (no user waits):
│
├─ IA Inference (Batch job, off-peak)
│  ├─ Generate embedding: < 200ms
│  ├─ Infer emotion/category: < 300ms
│  └─ Update quote: < 100ms
│
└─ Completed in background (user already moved on)
```

### Search Latency: Buscar

```
QUERY TIMELINE (< 1s for 100 quotes):

Input: "motivación para escribir"
│
├─ 0-50ms: Tokenize, prepare embedding
├─ 50-200ms: Vector similarity (IVFFLAT) in pgvector
├─ 200-250ms: Keyword search in indexes
├─ 250-300ms: Hybrid rank (0.3 keyword + 0.7 semantic)
├─ 300-350ms: Fetch result metadata
└─ 350-500ms: Serialize + return response

USER SEES: Results in < 1s ✅
```

---

## 🔐 Security Architecture

```
Layer 1: Authentication
├─ JWT token (no session)
└─ User context in request

Layer 2: Row-Level Security (RLS)
├─ Every query: WHERE user_id = auth.uid()
├─ Cannot bypass at SQL level
└─ Supabase enforces

Layer 3: Input Validation
├─ Server-side only (never trust client)
├─ Type checking (Go struct tags)
└─ Length/format validation

Layer 4: Output Sanitization
├─ Markdown → HTML (allowed tags only)
├─ No JavaScript injection
└─ HTML entities escaped

Layer 5: Soft Delete
├─ is_active flag protects
└─ Recovery possible (future feature)
```

---

## 🧪 Testing Strategy (High-Level)

```
Unit Tests:
├─ Search ranking algorithm (hybrid)
├─ Slug generation (deterministic)
├─ Markdown validation
└─ Duplicate detection logic

Integration Tests:
├─ Memorizar: save quote + embedding
├─ Buscar: mood → categories → results
├─ Reflexiones: auto-save + publish
└─ Palabras: CRUD + uniqueness

E2E Tests (Cypress):
├─ Complete capture flow (< 30s)
├─ Search find relevant result
├─ Edit & republish reflection
└─ Manage word collection
```

---

**Versión:** 1.0  
**Fecha:** Agosto 7, 2026  
**Estado:** ✅ Listo para SDD técnico  
**Siguiente:** Software Design Document (SDD) con arquitectura técnica detallada
