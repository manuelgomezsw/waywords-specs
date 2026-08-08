# Waywords - Specifications & Documentation

**The Path of Words** — A personal literary content management platform with intelligent semantic search, reflection writing, and vocabulary building.

🏗️ **This is the central documentation hub for Waywords.**

---

## 📚 Project Repositories

| Repo | Purpose | Language |
|------|---------|----------|
| **[waywords-specs](https://github.com/manuelgomezsw/waywords-specs)** (this) | Functional specs, architecture, SDD, documentation | English |
| **[waywords-backend](https://github.com/manuelgomezsw/waywords-backend)** | Go + Gin REST API server | English |
| **[waywords-frontend](https://github.com/manuelgomezsw/waywords-frontend)** | Angular 19 web application | English |

---

## 📖 Specification Documents

All development starts from these specifications. Read in order:

### 1. **Functional Specifications**

- [📋 **FUNCTIONAL_SPECS_INDEX.md**](./docs/specs/FUNCTIONAL_SPECS_INDEX.md)
  - Complete product overview
  - 4 core features: Memorizar, Buscar, Reflexiones, Palabras
  - Data flow diagrams
  - Tech stack recommendation
  - MVP scope & roadmap

### 2. **Feature Specifications** (One per section)

- [🧠 **SPEC_01_MEMORIZAR.md**](./docs/specs/SPEC_01_MEMORIZAR.md)
  - Quick-capture flow for quotes/phrases
  - Silent IA inference in background
  - Validation & duplicate detection
  - Target: < 30 seconds end-to-end

- [🔍 **SPEC_02_BUSCAR.md**](./docs/specs/SPEC_02_BUSCAR.md)
  - Intelligent hybrid search (30% keyword + 70% semantic)
  - Mood-driven path (emoji selector)
  - Direct text search path
  - Ranking algorithm detailed

- [💭 **SPEC_03_REFLEXIONES.md**](./docs/specs/SPEC_03_REFLEXIONES.md)
  - Markdown editor with split view
  - Auto-save every 10 seconds
  - Draft (private) & Published (URL public) states
  - Slug generation for URLs

- [📚 **SPEC_04_PALABRAS.md**](./docs/specs/SPEC_04_PALABRAS.md)
  - Personal vocabulary dictionary
  - Flashcard-style cards
  - Metadata: emotion, category, context
  - Search & filtering

### 3. **Architectural Specifications**

- [🏛️ **QUALITY_ATTRIBUTES.md**](./docs/specs/QUALITY_ATTRIBUTES.md)
  - Performance targets (30s capture, <1s search)
  - Usability principles (mood-driven, minimal)
  - Privacy model (personal collection, soft delete)
  - Reliability & consistency rules
  - Scalability considerations
  - Product clarity (not a social network)

- [🎨 **BRAND_IDENTITY.md**](./docs/specs/BRAND_IDENTITY.md)
  - App name: Waywords
  - Visual identity (Índigo Profundo primary color)
  - Typography (Inter sans-serif)
  - Logo (simple comilla mark)
  - Tone of voice (conversational, empathetic)
  - Accessibility (WCAG 2.1 AA)

---

## 🚀 Implementation Phases

### Phase 1: MVP (Weeks 1-6)
- ✅ Memorizar (capture + background IA)
- ✅ Buscar (hybrid search)
- ✅ Reflexiones (editor + publish)
- ✅ Palabras (CRUD + search)

### Phase 2: Early Features (Weeks 7-12)
- Notifications
- Statistics
- Data export
- Web clipper

### Phase 3: Premium (Weeks 13+)
- Social features (public profiles)
- Community
- API
- Mobile apps

---

## 🛠️ Tech Stack

| Layer | Technology | Why |
|-------|-----------|-----|
| **Backend** | Go + Gin | Lightweight, fast, typed |
| **Frontend** | Angular 19 | Robust, signals-based, TypeScript |
| **Database** | Supabase (PostgreSQL + pgvector) | Native vector search, economical |
| **Embeddings** | Sentence Transformers (local) | Fast, free, no API calls |
| **IA Tagging** | Claude API | One-time + batch processing |
| **Markdown** | markdown-it | Lightweight, safe |

---

## 📐 Key Architectural Decisions

1. **Local embeddings** (Sentence Transformers) — No API latency, full privacy
2. **Hybrid search** (30% keyword + 70% semantic) — Better intent matching
3. **Auto-save async** (10s) — Users never blocked
4. **Silent IA inference** — User discovers in search (magic moment)
5. **Soft delete everywhere** — Privacy + recovery path
6. **Personal collection model** — No sharing in MVP (simplifies everything)
7. **Stateless backend** — Scales horizontally, no session state

---

## 🔐 Core Privacy Principles

- **Personal collection:** Data never public by default
- **No social network:** No feeds, trending, or network effects in MVP
- **User owns their data:** Absolute ownership
- **Transparent IA:** User sees inferred tags when searching
- **Soft delete:** Nothing deleted permanently (recovery available)

---

## 📝 Next: Software Design Document (SDD)

The SDD will detail:
- ✅ Complete API specifications (endpoints, request/response)
- ✅ Database schema (full DDL + migrations)
- ✅ Frontend component architecture
- ✅ IA/ML pipeline (embeddings + tagging)
- ✅ Deployment strategy
- ✅ Testing strategy

**Location:** Will be in `docs/sdd/` once created

---

## 🏃 Getting Started for Developers

### Prerequisites
- Go 1.21+
- Node.js 20+ / npm 10+
- PostgreSQL 15+ with pgvector extension
- Docker (recommended)

### Clone & Setup

```bash
# Clone all repos
git clone https://github.com/manuelgomezsw/waywords-specs.git
git clone https://github.com/manuelgomezsw/waywords-backend.git
git clone https://github.com/manuelgomezsw/waywords-frontend.git

# Backend setup
cd waywords-backend
go mod download
# See README.md in that repo

# Frontend setup
cd waywords-frontend
npm install
# See README.md in that repo
```

---

## 📋 Development Guidelines

### Language
- **All development in English** (code, comments, commits, PRs)
- Spanish documentation as needed (separate docs)

### Code Style
- **Backend:** Go conventions + Gin framework patterns
- **Frontend:** Angular 19 best practices + TypeScript strict mode

### Branches
- `main` — Production ready
- `develop` — Development branch
- `feature/*` — Feature branches
- `fix/*` — Bug fixes

### Commits
- Use [Conventional Commits](https://www.conventionalcommits.org/)
- Examples:
  - `feat: add hybrid search algorithm`
  - `fix: quote duplicate detection`
  - `docs: update capture flow`

---

## 🤝 Contributing

1. Read relevant spec
2. Reference quality attributes for that feature
3. Check architecture decisions
4. Create feature branch
5. Implement following Go/Angular standards
6. Test thoroughly (unit + integration)
7. Create PR linking to spec section

---

## 📞 Links

- **GitHub Organization:** https://github.com/manuelgomezsw
- **Waywords Specs:** https://github.com/manuelgomezsw/waywords-specs
- **Waywords Backend:** https://github.com/manuelgomezsw/waywords-backend
- **Waywords Frontend:** https://github.com/manuelgomezsw/waywords-frontend

---

## 📝 Version & Status

| Version | Date | Status |
|---------|------|--------|
| 1.0 | Aug 8, 2026 | ✅ Specs Complete, Ready for SDD |

---

**Next Step:** Create Software Design Document in `docs/sdd/SDD.md`

Last updated: August 8, 2026
