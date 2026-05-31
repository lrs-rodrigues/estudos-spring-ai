#!/bin/bash
# drift-sensor.sh — detect specs without .ctx.md and unimplemented features
# Usage: bash .claude/sensors/drift-sensor.sh

echo "=== Drift Sensor ==="
DRIFT=0

echo "--- Specs missing .ctx.md ---"
while IFS= read -r f; do
  ctx="${f%.md}.ctx.md"
  if [ ! -f "$ctx" ]; then
    echo "MISSING CTX: $ctx"
    DRIFT=1
  fi
done < <(find .specs/features -name "*.md" | grep -v "\.ctx\.md" 2>/dev/null)

echo ""
echo "--- Features not yet implemented (.ctx.md still has placeholder) ---"
while IFS= read -r f; do
  type=$(grep "^type:" "$f" | awk '{print $2}')
  if [ "$type" = "feature" ]; then
    echo "NOT IMPLEMENTED: $f"
  fi
done < <(find . -name "*.ctx.md" | xargs grep -l "implemented-in: (fill" 2>/dev/null)

echo ""
echo "--- Cucumber .feature files without matching .ctx.md ---"
while IFS= read -r f; do
  feature=$(basename "$f" .feature)
  if ! find .specs -name "${feature}.ctx.md" 2>/dev/null | grep -q .; then
    echo "ORPHAN FEATURE: $f"
    DRIFT=1
  fi
done < <(find e2e -name "*.feature" 2>/dev/null)

echo ""
if [ $DRIFT -eq 0 ]; then
  echo "STATUS: CLEAN — no drift detected"
else
  echo "STATUS: DRIFT FOUND — update .ctx.md files before generating new code"
fi
