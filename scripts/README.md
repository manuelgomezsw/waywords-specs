# Scripts - Waywords Specs

Utility scripts for documentation validation.

## Pre-push Hook Setup

Before pushing documentation, all validation checks will run locally.

### Installation

Run this once after cloning:

```bash
bash scripts/setup-hooks.sh
```

This will:
1. Create `.git/hooks/pre-push` that runs `scripts/pre-push.sh`
2. Make all scripts executable

### What It Validates

The pre-push hook validates:

✅ **Markdown Files Existence**
- Checks that docs/specs/*.md files exist
- Counts total markdown files

✅ **Frontmatter Validation**
- Ensures each spec has YAML frontmatter (---)
- Validates required metadata structure

✅ **Documentation Structure**
- Checks for README.md
- Checks for GITFLOW.md
- Checks for branch protection rules

✅ **Common Issues**
- Scans for TODO/FIXME markers
- Detects incomplete documentation

### Usage

**Push normally:**
```bash
git push origin develop
```

The hook will run automatically and either:
- ✅ Allow push if all checks pass
- ❌ Block push if critical files missing
- ⚠️ Warn if optional issues found

**Skip hook (not recommended):**
```bash
git push --no-verify
```

### Common Issues

**❌ Markdown files not found**
```bash
# Ensure all specs exist in docs/specs/
ls -la docs/specs/

# Required files:
# - SPEC_01_MEMORIZAR.md
# - SPEC_02_BUSCAR.md
# - SPEC_03_REFLEXIONES.md
# - SPEC_04_PALABRAS.md
# - QUALITY_ATTRIBUTES.md
# - BRAND_IDENTITY.md
# - FUNCTIONAL_SPECS_INDEX.md
```

**❌ Missing frontmatter**
```bash
# Add YAML frontmatter to top of file:
---
name: file-slug
description: Short description
metadata:
  type: project
---

Your content here...
```

### Disable Hook Temporarily

If you need to skip:

```bash
git push --no-verify

# Then fix issues and re-run:
bash scripts/pre-push.sh
```

## Manual Validation

Run validation manually anytime:

```bash
bash scripts/pre-push.sh
```

## Contributing

When adding new specs or updating documentation, ensure:
1. Proper YAML frontmatter
2. Clear structure and sections
3. Links to related specs
4. No broken internal references
