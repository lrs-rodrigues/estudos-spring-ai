#!/bin/bash
# maintenance-sensor.sh
# Detects stale or inconsistent context files

OUTPUT=".claude/sensors/output/maintenance.toon"
mkdir -p .claude/sensors/output

echo "# maintenance report" > $OUTPUT
echo "generated: $(date +%Y-%m-%d)" >> $OUTPUT

ISSUES=0

# active lessons in SPEC.toon not reflected in focus.toon
echo "" >> $OUTPUT
echo "[context-inconsistencies]" >> $OUTPUT
echo "issue" >> $OUTPUT

ACTIVE_IN_SPEC=$(grep -A100 "\[active" .specs/SPEC.toon \
  | grep -v "^\[" | grep -v "^id" | grep -v "^$" \
  | grep -v "\[" | awk -F'|' '{print $2}' | xargs 2>/dev/null)

FOCUS_LESSON=$(grep "^\[active-lesson\]" -A1 .claude/context/focus.toon \
  | tail -1 | xargs 2>/dev/null)

if [ -n "$ACTIVE_IN_SPEC" ] && [ "$FOCUS_LESSON" = "none" ]; then
  echo "SPEC.toon has active lessons but focus.toon shows none" >> $OUTPUT
  ISSUES=$((ISSUES+1))
fi

# specs in .changes/ older than 30 days with no activity
echo "" >> $OUTPUT
echo "[stale-changes]" >> $OUTPUT
echo "spec | days-old" >> $OUTPUT

find .specs/.changes/ -name "*.ctx.md" 2>/dev/null | while read spec; do
  modified=$(stat -c %Y "$spec" 2>/dev/null || stat -f %m "$spec" 2>/dev/null)
  now=$(date +%s)
  age=$(( (now - modified) / 86400 ))
  if [ "$age" -gt 30 ]; then
    echo "$(basename $spec) | ${age}d" >> $OUTPUT
    ISSUES=$((ISSUES+1))
  fi
done

# focus.toon updated field check (warn if older than 7 days)
echo "" >> $OUTPUT
echo "[stale-context-files]" >> $OUTPUT
echo "file | days-since-update" >> $OUTPUT

for ctx in .claude/context/*.toon; do
  modified=$(stat -c %Y "$ctx" 2>/dev/null || stat -f %m "$ctx" 2>/dev/null)
  now=$(date +%s)
  age=$(( (now - modified) / 86400 ))
  if [ "$age" -gt 7 ]; then
    echo "$(basename $ctx) | ${age}d" >> $OUTPUT
    ISSUES=$((ISSUES+1))
  fi
done

echo "" >> $OUTPUT
echo "total-issues: $ISSUES" >> $OUTPUT

cat $OUTPUT
