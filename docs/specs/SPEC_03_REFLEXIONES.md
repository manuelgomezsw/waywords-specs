# ESPECIFICACIÓN FUNCIONAL: 💭 REFLEXIONES

## 1. DESCRIPCIÓN GENERAL

La sección **Reflexiones** es el espacio de escritura personal donde el usuario puede escribir, editar y publicar sus reflexiones en formato Markdown simple. Funciona como un micro-blog o diario digital con opciones de privacidad (Draft/Published).

## 2. OBJETIVO

Permitir que el usuario profundice en sus pensamientos escribiendo reflexiones libremente en Markdown, con la capacidad de guardar como borrador (Draft) o publicar con URL amigable (Published).

## 3. FLUJO DE USUARIO

### 3.1 Flujo Principal - Crear Reflexión

```
1. Usuario abre sección "Reflexiones"
   ↓
2. Ve lista de sus reflexiones (vacía al principio)
   ↓
3. Botón: [+ Nueva reflexión]
   ↓
4. Se abre editor Markdown
   ↓
5. Usuario escribe:
   - Título (automático primer # si no tiene)
   - Contenido en Markdown
   ↓
6. Usuario ve Preview en tiempo real (split view)
   ↓
7. Botón: [GUARDAR COMO BORRADOR]
   ↓
8. Reflexión se guarda como "Draft"
   ↓
9. Toast: "✅ Guardada como borrador"
   ↓
10. Usuario vuelve a lista
```

### 3.2 Flujo - Publicar Reflexión

```
1. Usuario abre reflexión en modo Draft
   ↓
2. Botón: [PUBLICAR]
   ↓
3. Modal: "¿Deseas publicar?"
   - Título será: [Mostrar en dialog]
   - URL será: quotes.com/@usuario/titulo-reflexion
   ↓
4. Usuario confirma [PUBLICAR]
   ↓
5. Reflexión cambia a "Published"
   ↓
6. Toast: "✅ Publicada! Enlace: [URL amigable]"
   ↓
7. Botón para copiar enlace
```

### 3.3 Flujo - Editar Reflexión

```
1. Usuario ve lista de reflexiones
2. Selecciona una (Draft o Published)
   ↓
3. Se abre en editor
   ↓
4. Usuario hace cambios
   ↓
5. Botón: [GUARDAR CAMBIOS]
   ↓
6. Si es Published y cambios significativos:
   Toast: "Cambios guardados. Publicado: 2 horas atrás"
   ↓
7. Se actualiza fecha "updated_at"
```

### 3.4 Flujo - Despublicar Reflexión

```
1. Usuario en reflexión Published
2. Botón: [DESPUBLICAR]
   ↓
3. Confirmación: "Volverá a Draft y el enlace no funcionará"
   ↓
4. Usuario confirma
   ↓
5. Reflexión vuelve a Draft
   ↓
6. Toast: "Despublicada"
```

### 3.5 Flujo - Eliminar Reflexión

```
1. Usuario en lista
2. Click derecho o menú en reflexión
3. Opción: [Eliminar]
   ↓
4. Confirmación: "¿Eliminar esta reflexión? No se puede deshacer"
   ↓
5. Usuario confirma
   ↓
6. Reflexión se elimina (soft delete, is_active = false)
   ↓
7. Toast: "Reflexión eliminada"
```

## 4. ELEMENTOS UI

### 4.1 Vista Lista

```
┌─────────────────────────────────────────┐
│ 💭 REFLEXIONES                          │
├─────────────────────────────────────────┤
│                                         │
│ [+ Nueva reflexión]                     │
│                                         │
│ ─────────────────────────────────────── │
│                                         │
│ 📝 Título: "Mi primer cambio"           │
│ 📅 23 ago 2024 | 📌 DRAFT               │
│ [Editar] [Publicar] [⋯]                 │
│                                         │
│ ─────────────────────────────────────── │
│                                         │
│ 📝 Título: "Reflexión sobre la vida"    │
│ 📅 20 ago 2024 | 🌐 PUBLICADA           │
│ [📋 Copiar enlace]                      │
│ [Editar] [Despublicar] [⋯]              │
│                                         │
│ ─────────────────────────────────────── │
│                                         │
│ 📝 Título: "Notas aleatorias"           │
│ 📅 15 ago 2024 | 📌 DRAFT               │
│ [Editar] [Publicar] [⋯]                 │
│                                         │
└─────────────────────────────────────────┘
```

### 4.2 Editor Markdown

```
┌──────────────────────────────────────────────────┐
│ 💭 REFLEXIONES > Nueva                           │
├──────────────────────────────────────────────────┤
│                                                  │
│ ┌─ EDITOR ──────────────────────────────────┐   │
│ │ # Título de mi reflexión                  │   │
│ │                                            │   │
│ │ Hoy leí una cita que me hizo pensar...    │   │
│ │                                            │   │
│ │ **Negrita** *Cursiva*                     │   │
│ │                                            │   │
│ │ - Lista 1                                  │   │
│ │ - Lista 2                                  │   │
│ │                                            │   │
│ └────────────────────────────────────────────┘   │
│                                                  │
│ ┌─ PREVIEW ─────────────────────────────────┐   │
│ │ Título de mi reflexión                     │   │
│ │ ═════════════════════════════               │   │
│ │                                             │   │
│ │ Hoy leí una cita que me hizo pensar...     │   │
│ │                                             │   │
│ │ Negrita Cursiva                             │   │
│ │                                             │   │
│ │ • Lista 1                                   │   │
│ │ • Lista 2                                   │   │
│ │                                             │   │
│ └─────────────────────────────────────────────┘   │
│                                                  │
│  [GUARDAR COMO BORRADOR]  [PUBLICAR]             │
│                                                  │
└──────────────────────────────────────────────────┘
```

### 4.3 Modal - Publicar

```
┌─────────────────────────────────────────┐
│ Publicar reflexión                      │
├─────────────────────────────────────────┤
│                                         │
│ Título:                                 │
│ "Mi primer cambio"                      │
│                                         │
│ URL pública:                            │
│ quotes.com/@username/mi-primer-cambio   │
│                                         │
│ ✅ Aparecerá en tu perfil público       │
│ ✅ Otros usuarios podrán verla          │
│                                         │
│ [PUBLICAR]  [CANCELAR]                  │
│                                         │
└─────────────────────────────────────────┘
```

## 5. DATOS / CAMPOS

### 5.1 Tabla: reflections

```sql
{
  id: UUID (PK),
  user_id: UUID (FK),
  title: VARCHAR(255),
  content: TEXT (Markdown),
  slug: VARCHAR(255) UNIQUE (para URL amigable),
  
  -- Estado
  status: ENUM ('draft', 'published'),
  
  -- Metadata
  word_count: INT,
  reading_time: INT (segundos estimados),
  preview_text: VARCHAR(255) (primeras 255 chars para list),
  
  -- Timestamps
  created_at: TIMESTAMP,
  updated_at: TIMESTAMP,
  published_at: TIMESTAMP (nullable),
  
  is_active: BOOLEAN DEFAULT true
}
```

### 5.2 Validación de Markdown

Soportar:
- Headers: `# ## ### #### ##### ######`
- Bold: `**texto** o __texto__`
- Italic: `*texto* o _texto_`
- Listas: `- item` o `* item` o `1. item`
- Quotes: `> texto`
- Links: `[texto](url)` (no videos, solo links)
- Code inline: `` `código` ``
- Saltos de línea: `\n`

NO soportar:
- HTML directo
- Iframes (seguridad)
- Imágenes (MVP)

## 6. REGLAS DE NEGOCIO

1. **Editor local:** El contenido se guarda automáticamente cada 10 segundos (auto-save).

2. **Slug automático:** Se genera del título (sanitizado, lowercase, sin espacios).
   - "Mi primer cambio" → "mi-primer-cambio"

3. **Título requerido:** Mínimo 3 caracteres, máximo 100.

4. **Contenido mínimo:** Mínimo 50 caracteres para poder publicar.

5. **Draft indefinido:** Un Draft puede estar guardado sin publicar indefinidamente.

6. **Published es público:** Una vez publicada, el URL es público y compartible.

7. **Despublicar oculta:** La reflexión vuelve a Draft, URL no funciona más.

8. **Edición post-publish:** Se puede editar reflexión publicada, update_at se actualiza.

9. **No hay versiones:** No hay historial de versiones (MVP).

10. **Soft delete:** Eliminar marca is_active = false, no borra datos.

## 7. ACCIONES / CTAS

| Botón | Acción | Resultado |
|-------|--------|-----------|
| + Nueva reflexión | Abre editor vacío | Página editor |
| Editar | Abre reflexión en editor | Página editor |
| GUARDAR COMO BORRADOR | Valida y guarda | Toast + lista actualizada |
| PUBLICAR | Valida, publica, genera slug | URL amigable generada |
| DESPUBLICAR | Vuelve a Draft | Reflexión oculta |
| Eliminar | Soft delete | Reflexión desaparece de lista |
| Copiar enlace | Copia URL al clipboard | Toast: "Copiado" |
| Preview | Muestra renderización | Split view |

## 8. ESTADOS

| Estado | Descripción |
|--------|------------|
| **Draft** | Borrador, solo el usuario lo ve |
| **Published** | Publicada, URL pública, visible para otros |
| **Editing** | En proceso de edición |
| **Saving** | Guardando automático |
| **Saved** | Guardada con éxito |

## 9. CASOS EDGE

| Caso | Manejo |
|------|--------|
| Usuario navega sin guardar | Auto-save cada 10s, advierte si hay cambios sin guardar |
| Título muy largo | Truncado a 100 chars automático |
| Slug duplicado | Sistema agrega -1, -2, etc. |
| Markdown inválido | Se renderiza como plain text el contenido inválido |
| Usuario intenta publicar vacío | Botón PUBLICAR deshabilitado si < 50 chars |
| Elimina reflexión importante | Soft delete, se puede recuperar (futuro feature) |
| Dos usuarios mismo slug | Imposible, slug es único con user_id |
| Usuario intenta HTML inyectado | Se sanitiza automático, se renderiza como texto |

## 10. INTEGRACIONES

- **Backend:** POST/PUT/DELETE /api/reflections
- **Markdown parser:** markdown-it (librería ligera)
- **DB:** Supabase PostgreSQL
- **URL generation:** Slug automatizado (sanitización de title)

## 11. SEO / PUBLICIDAD (Futuro)

- URL amigable: `quotes.com/@username/titulo-slug`
- Meta tags en reflexiones publicadas
- Compartir en redes sociales

## 12. MÉTRICAS DE ÉXITO

- % reflexiones publicadas vs drafts: > 30%
- Promedio palabras por reflexión: 200-500
- % reflexiones compartidas: > 10%
- Tiempo en editor promedio: 10-30 minutos
- Satisfacción usuario (feedback): > 4.5/5

## 13. NOTAS DE IMPLEMENTACIÓN

- Auto-save debe ser silencioso (toast pequeño)
- Preview debe actualizar en tiempo real (0 latencia)
- Markdown validator debe ser en frontend (no llama backend)
- Slug generation debe evitar collisions
- Borrador no publicado debe poder existir por siempre
- Considerar libreería markdown ligera (no pesada)
- Link preview: cuando pega URL, mostrar preview (futuro)
