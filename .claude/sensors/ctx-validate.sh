#!/bin/bash
# ctx-validate.sh — validate all .ctx.md files have required frontmatter
# Usage: bash .claude/sensors/ctx-validate.sh

echo "=== CTX Validate ==="
ERRORS=0

while IFS= read -r f; do
  FILE_ERRORS=0

  for field in "ctx-version" "type" "scope" "load-when" "tokens"; do
    if ! grep -q "^${field}:" "$f"; then
      echo "INVALID [$f]: missing $field"
      FILE_ERRORS=1
      ERRORS=$((ERRORS + 1))
    fi
  done

  LINES=$(wc -l < "$f")
  if [ "$LINES" -gt 150 ]; then
    echo "WARNING [$f]: $LINES lines — exceeds 150 line limit, consider splitting"
  fi

  if [ $FILE_ERRORS -eq 0 ]; then
    echo "OK: $f"
  fi
done < <(find . -name "*.ctx.md" -not -path "./.git/*")

echo ""
if [ $ERRORS -eq 0 ]; then
  echo "STATUS: ALL VALID"
else
  echo "STATUS: $ERRORS error(s) found — fix before committing"
fi

exit $ERRORS
