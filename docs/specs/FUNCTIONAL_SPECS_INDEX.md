# 📖 ÍNDICE DE ESPECIFICACIONES FUNCIONALES - QUOTES MVP

## Visión General del Producto

**Quotes** es una plataforma personal de aprendizaje y reflexión donde el usuario puede:
1. 🧠 **Memorizar** - Guardar citas/frases que desea recordar
2. 🔍 **Buscar** - Encontrar en su colección usando IA inteligente
3. 💭 **Reflexionar** - Escribir libremente en Markdown
4. 📚 **Aprender** - Guardar palabras nuevas y sus significados

---

## Especificaciones por Sección

### 1. 🧠 MEMORIZAR
**Archivo:** `SPEC_01_MEMORIZAR.md`

**Propósito:** Captura rápida de citas/frases con enriquecimiento inteligente posterior

**Flujo clave:**
- Usuario ingresa cita + autor
- Sistema pregunta si quiere agregar contexto (emoción, categoría)
- Si no completa, IA INFIERE automáticamente
- Datos guardados listos para búsqueda inteligente

**Datos generados:**
- Cita completa
- Autor/Fuente
- Contexto (emoción, categoría, intención)
- Embedding vectorial (para búsqueda semántica)
- Keywords summary (para búsqueda keyword)

**Métrica de éxito:** Tiempo de captura < 30 segundos

---

### 2. 🔍 BUSCAR
**Archivo:** `SPEC_02_BUSCAR.md`

**Propósito:** Encontrar citas en la colección personal usando búsqueda inteligente

**Flujos:**
- **Path A (Mood-driven):** ¿Cómo te sientes? → Categorías sugeridas → Resultados
- **Path B (Directa):** Input de búsqueda → Resultados en tiempo real

**Tecnología:**
- Búsqueda keyword (palabras clave en contenido)
- Búsqueda semántica (matching de significado con embeddings)
- Hybrid ranking (combina ambas, prioriza semántica 70%)

**Resultados:**
- Cards simples: cita + autor + botones expandir/copiar
- Metadatos expandibles: emoción, categoría, intención, fuente

**Métrica de éxito:** Click-through rate > 50%, satisfacción > 4/5

---

### 3. 💭 REFLEXIONES
**Archivo:** `SPEC_03_REFLEXIONES.md`

**Propósito:** Espacio de escritura personal tipo micro-blog/diario

**Características:**
- Editor Markdown simple (bold, italic, listas, quotes, links)
- Split view: editor + preview en tiempo real
- Auto-save cada 10 segundos
- Estados: Draft (privada) o Published (URL pública amigable)

**Flujo:**
- Usuario escribe libremente
- Puede guardar como Draft indefinidamente
- O publicar con URL: quotes.com/@usuario/titulo-slug
- Puede despublicar para ocultar

**Seguridad:**
- Sanitiza HTML (no permite inyección)
- Solo markdown permitido
- URLs públicas pero no indexadas (futuro)

**Métrica de éxito:** 30%+ reflexiones publicadas, 200-500 palabras promedio

---

### 4. 📚 PALABRAS
**Archivo:** `SPEC_04_PALABRAS.md`

**Propósito:** Diccionario personal de palabras nuevas aprendidas

**Estructura:**
- Palabra + Significado (obligatorios)
- ¿Por qué la recuerdas? (contexto, opcional)
- Emoción + Categoría (para organización)

**Interacción:**
- Cards tipo flashcards
- "Ver más" para definiciones largas
- Expandir metadata (emoción, categoría, por qué)
- Búsqueda en tiempo real (keyword en palabra + definición)
- Filtro por categoría

**Datos:**
- Palabra
- Definición completa
- Contexto personal
- Emoción asociada
- Categoría

**Métrica de éxito:** 10+ palabras por usuario, 40%+ con contexto completo

---

## 🎯 Matriz de Integración

| Sección | Input | Output | Clave Técnica | IA Involved |
|---------|-------|--------|---------------|------------|
| Memorizar | Cita + Autor | Cita guardada + Metadata | Validación, Embedding gen | Sí (inferencia silenciosa) |
| Buscar | Mood/Texto | Top 10 citas relevantes | Hybrid search + Ranking | Sí (semantic search) |
| Reflexiones | Markdown | Reflexión Draft/Published | Editor, Markdown parser | No |
| Palabras | Palabra + Def | Palabra guardada + Metadata | Búsqueda keyword | Sí (inferencia futura) |

---

## 📊 Data Flow General

```
Usuario escribe en MEMORIZAR
    ↓
Sistema guarda + IA infiere metadata
    ↓
Embedding + Keywords summary generados
    ↓
BUSCAR usa esos datos para matching inteligente
    ↓
Usuario encuentra cita perfecta (intención matcheada)
    ↓
Usuario puede escribir REFLEXIÓN sobre esa cita
    ↓
Usuario aprende palabras nuevas → PALABRAS
    ↓
Ciclo completo de aprendizaje
```

---

## 🔄 Dependencias Entre Secciones

**MVP (Independientes):**
- 🧠 MEMORIZAR → Funciona solo
- 🔍 BUSCAR → Depende de MEMORIZAR
- 💭 REFLEXIONES → Funciona solo (independiente)
- 📚 PALABRAS → Funciona solo (independiente)

**Futuro (Conectar):**
- REFLEXIONES pueden linkear a MEMORIZAR
- PALABRAS pueden venir de MEMORIZAR
- BUSCAR puede sugerir PALABRAS relacionadas

---

## 🗄️ Schema de Base de Datos Resumen

```sql
-- Tabla Principal
quotes (
  id, user_id, content, author, source,
  emotion, category, intent, keywords_summary, embedding,
  created_at, updated_at, is_active
)

-- Reflexiones
reflections (
  id, user_id, title, content (markdown), slug,
  status (draft/published), word_count, reading_time,
  created_at, updated_at, published_at, is_active
)

-- Palabras
words (
  id, user_id, word, definition, context,
  emotion, category, search_keywords,
  created_at, updated_at, is_active
)

-- Índices clave
quotes: (user_id, is_active), (category), (emotion), (embedding IVFFLAT)
reflections: (user_id, status), (slug)
words: (user_id, is_active), (category), (emotion)
```

---

## 🛠️ Tech Stack (Recomendado)

| Layer | Tecnología | Por qué |
|-------|-----------|--------|
| Frontend | Angular 17 | Ya existe |
| Backend | Go + Gin | Ya existe, ligero |
| Database | Supabase (PostgreSQL + pgvector) | Embeddings nativos, económico |
| Embeddings | Sentence Transformers | Local, gratis, sin API calls |
| LLM (Tagging) | Claude API | Una vez inicial + mantenimiento |
| Editor Markdown | markdown-it | Ligero, sin dependencias pesadas |
| Deployment | Supabase + App Engine | Cloud económico |

---

## 📱 Navegación Principal

```
Tab Navigation:
├─ 🏠 Home (Dashboard)
├─ 🧠 Memorizar
├─ 🔍 Buscar
├─ 💭 Reflexiones
└─ 📚 Palabras

Settings / Perfil (futuro)
```

---

## 🎯 Hito MVP

**Objetivos:**
- ✅ Usuario puede guardar citas con contexto smart
- ✅ Usuario puede buscar citas por mood/texto con IA
- ✅ Usuario puede escribir y publicar reflexiones
- ✅ Usuario puede guardar y organizar palabras
- ✅ Todo funciona en colección personal (sin datos públicos compartidos)

**Out of Scope MVP:**
- ❌ Sharing social entre usuarios
- ❌ Colaboración
- ❌ Gamification (badges, streaks)
- ❌ Integraciones externas (Kindle, Medium, etc)

---

## 📈 Roadmap Fases

### Fase 1 (MVP): Semanas 1-6
- ✅ Memorizar (capture básica + IA inference)
- ✅ Buscar (hybrid search)
- ✅ Reflexiones (editor + publish)
- ✅ Palabras (CRUD + búsqueda)

### Fase 2 (Early Features): Semanas 7-12
- Input alternativo (opción B: web clipper)
- Notificaciones de revisión
- Estadísticas personales
- Exportar datos

### Fase 3 (Premium): Semanas 13+
- Social features (perfiles públicos)
- Compartir reflexiones
- Comunidad de palabras
- API pública
- Apps móviles nativas

---

## 📋 Checklist para SDD

Cuando crees el Software Design Document, asegúrate de:

- [ ] Leer cada SPEC completa
- [ ] Entender flujos end-to-end
- [ ] Mapear componentes necesarios (Frontend + Backend)
- [ ] Definir endpoints API para cada sección
- [ ] Diseñar esquema de datos completo
- [ ] Planificar IA/ML pipeline (embeddings, tagging)
- [ ] Estimar latencias y performance
- [ ] Identificar dependencias técnicas
- [ ] Crear diagrama de arquitectura
- [ ] Planificar testing strategy

---

## 🤝 Preguntas Frecuentes (Derivadas de las Specs)

**P: ¿Qué pasa si no agrego contexto en Memorizar?**
R: IA infiere automáticamente en background, lo descubrirás cuando busques.

**P: ¿Puedo editar una reflexión publicada?**
R: Sí, pero se actualiza su fecha de publicación.

**P: ¿Hay límite de palabras?**
R: No en MVP, pero soft limit de 1000 en futuro.

**P: ¿La búsqueda es offline?**
R: No requiere API (embeddings local), solo necesita BD.

**P: ¿Puedo compartir mis reflexiones?**
R: En MVP, solo con URL directa. Futuro: perfiles públicos.

---

**Última actualización:** Agosto 7, 2024
**Estado:** ✅ Listo para SDD
**Siguiente paso:** Crear Software Design Document basado en estas specs
