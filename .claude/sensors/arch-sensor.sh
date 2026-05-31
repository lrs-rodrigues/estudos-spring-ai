#!/bin/bash
# arch-sensor.sh — run ArchUnit tests and return only violations
# Usage: bash .claude/sensors/arch-sensor.sh

echo "=== Architecture Sensor ==="
RESULT=$(mvn test -pl domain -Dtest="*ArchTest" --no-transfer-progress 2>&1)
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "STATUS: CLEAN — no architecture violations"
else
  echo "STATUS: VIOLATIONS FOUND"
  echo ""
  echo "--- Violations ---"
  echo "$RESULT" | grep -A 5 "ArchAssertionError\|FAILED\|violated"
fi

exit $EXIT_CODE
