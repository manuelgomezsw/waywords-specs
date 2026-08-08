#!/bin/bash

# Setup pre-push hook for waywords-specs

HOOK_DIR=".git/hooks"
HOOK_FILE="$HOOK_DIR/pre-push"
SCRIPT_FILE="scripts/pre-push.sh"

# Make script executable
chmod +x "$SCRIPT_FILE"

# Create hook if it doesn't exist
if [ ! -f "$HOOK_FILE" ]; then
  # Create the hook that calls our script
  cat > "$HOOK_FILE" << 'HOOK'
#!/bin/bash
# Auto-generated pre-push hook
exec bash scripts/pre-push.sh
HOOK
  chmod +x "$HOOK_FILE"
  echo "✅ Pre-push hook installed"
else
  echo "⚠️  Pre-push hook already exists"
fi

echo "✅ Specs hooks setup complete"
echo ""
echo "Next time you push, the following will be validated:"
echo "  1. Markdown files structure"
echo "  2. Frontmatter validation"
echo "  3. Documentation files exist"
echo "  4. Common issues check"
