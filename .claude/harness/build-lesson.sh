#!/bin/bash
# build-lesson.sh
# Builds the specified lesson and returns compact output

LESSON=$1

if [ -z "$LESSON" ]; then
  # try to infer from focus.toon
  LESSON=$(grep "^\[active-lesson\]" -A1 .claude/context/focus.toon \
    | tail -1 | xargs 2>/dev/null)
fi

if [ -z "$LESSON" ] || [ "$LESSON" = "none" ]; then
  echo "ERROR: no lesson specified and no active lesson in focus.toon"
  exit 1
fi

LESSON_DIR="lessons/$LESSON"

if [ ! -d "$LESSON_DIR" ]; then
  echo "ERROR: lesson dir not found: $LESSON_DIR"
  exit 1
fi

echo "# build: $LESSON"
echo "started: $(date +%H:%M:%S)"

cd "$LESSON_DIR"
BUILD_OUTPUT=$(mvn clean package -q 2>&1)
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "status: success"
else
  echo "status: failed"
  echo ""
  echo "[errors]"
  echo "$BUILD_OUTPUT" | grep -E "ERROR|error:" | head -20
fi

echo "finished: $(date +%H:%M:%S)"
