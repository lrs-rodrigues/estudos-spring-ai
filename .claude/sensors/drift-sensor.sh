#!/bin/bash
# drift-sensor.sh
# Detects lessons without corresponding documentation or spec

OUTPUT=".claude/sensors/output/drift.toon"
mkdir -p .claude/sensors/output

echo "# drift report" > $OUTPUT
echo "generated: $(date +%Y-%m-%d)" >> $OUTPUT

ISSUES=0

# lessons/ dirs without a .docs entry
echo "" >> $OUTPUT
echo "[lessons-without-docs]" >> $OUTPUT
echo "lesson" >> $OUTPUT

find lessons/ -maxdepth 1 -mindepth 1 -type d \
  ! -name "_template" | sort | while read lesson_dir; do
  name=$(basename "$lesson_dir")
  doc=".docs/lessons/${name}.md"
  if [ ! -f "$doc" ]; then
    echo "$name" >> $OUTPUT
    ISSUES=$((ISSUES+1))
  fi
done

# lessons/ dirs without an active spec
echo "" >> $OUTPUT
echo "[lessons-without-spec]" >> $OUTPUT
echo "lesson" >> $OUTPUT

find lessons/ -maxdepth 1 -mindepth 1 -type d \
  ! -name "_template" | sort | while read lesson_dir; do
  name=$(basename "$lesson_dir")
  spec=".specs/lessons/${name}.ctx.md"
  archived=".specs/.archive/${name}.ctx.md"
  if [ ! -f "$spec" ] && [ ! -f "$archived" ]; then
    echo "$name" >> $OUTPUT
    ISSUES=$((ISSUES+1))
  fi
done

# active specs without a lesson/ dir
echo "" >> $OUTPUT
echo "[specs-without-lesson-dir]" >> $OUTPUT
echo "spec" >> $OUTPUT

find .specs/lessons/ -name "*.ctx.md" \
  ! -name "_template.ctx.md" | sort | while read spec; do
  name=$(basename "$spec" .ctx.md)
  if [ ! -d "lessons/$name" ]; then
    echo "$name" >> $OUTPUT
    ISSUES=$((ISSUES+1))
  fi
done

echo "" >> $OUTPUT
echo "total-issues: $ISSUES" >> $OUTPUT

cat $OUTPUT
