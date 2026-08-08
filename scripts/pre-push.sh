#!/bin/bash

# Pre-push hook for waywords-specs
# Validates documentation quality before pushing to remote

set -e

echo "🔍 Pre-push validation - Specs"
echo "=============================="

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

failed=0

# 1. Check Markdown files exist
echo -e "\n${YELLOW}1. Checking Markdown files...${NC}"
md_files=$(find docs/specs -name "*.md" 2>/dev/null | wc -l)
if [ $md_files -gt 0 ]; then
  echo -e "${GREEN}✅ Found $md_files Markdown files${NC}"
else
  echo -e "${RED}❌ No Markdown files found in docs/specs${NC}"
  failed=1
fi

# 2. Validate Markdown frontmatter
echo -e "\n${YELLOW}2. Validating Markdown frontmatter...${NC}"
invalid=0
for file in docs/specs/*.md; do
  if [ -f "$file" ]; then
    if ! head -1 "$file" | grep -q "^---"; then
      echo -e "${YELLOW}⚠️  $file missing frontmatter${NC}"
      invalid=$((invalid + 1))
    fi
  fi
done
if [ $invalid -eq 0 ]; then
  echo -e "${GREEN}✅ All files have frontmatter${NC}"
else
  echo -e "${YELLOW}⚠️  $invalid files missing frontmatter (optional)${NC}"
fi

# 3. Check README exists
echo -e "\n${YELLOW}3. Checking README...${NC}"
if [ -f "README.md" ]; then
  echo -e "${GREEN}✅ README.md exists${NC}"
else
  echo -e "${RED}❌ README.md not found${NC}"
  failed=1
fi

# 4. Check GITFLOW.md exists
echo -e "\n${YELLOW}4. Checking GITFLOW guidelines...${NC}"
if [ -f "GITFLOW.md" ]; then
  echo -e "${GREEN}✅ GITFLOW.md exists${NC}"
else
  echo -e "${RED}❌ GITFLOW.md not found${NC}"
  failed=1
fi

# 5. Validate branch protection rules doc
echo -e "\n${YELLOW}5. Checking branch protection rules...${NC}"
if [ -f ".github/BRANCH_PROTECTION.md" ]; then
  echo -e "${GREEN}✅ BRANCH_PROTECTION.md exists${NC}"
else
  echo -e "${YELLOW}⚠️  BRANCH_PROTECTION.md not found${NC}"
fi

# 6. Check for common issues
echo -e "\n${YELLOW}6. Scanning for common issues...${NC}"
issues=0

# Check for TODO/FIXME
if grep -r "TODO\|FIXME" docs/specs --include="*.md" 2>/dev/null | grep -v "^Binary"; then
  echo -e "${YELLOW}⚠️  Found TODO/FIXME markers${NC}"
  issues=$((issues + 1))
fi

if [ $issues -eq 0 ]; then
  echo -e "${GREEN}✅ No obvious issues found${NC}"
fi

# Final result
echo ""
echo "=============================="
if [ $failed -eq 0 ]; then
  echo -e "${GREEN}✅ All checks passed! Ready to push${NC}"
  exit 0
else
  echo -e "${RED}❌ Some checks failed:${NC}"
  echo "  - Ensure all required files exist"
  echo "  - Check docs/specs/*.md structure"
  exit 1
fi
