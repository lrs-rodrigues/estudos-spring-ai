#!/bin/bash
# test-sensor.sh — run tests and return only failures
# Usage: bash .claude/sensors/test-sensor.sh [unit|integration|all]

SCOPE=${1:-unit}
echo "=== Test Sensor ($SCOPE) ==="

case $SCOPE in
  unit)
    RESULT=$(mvn test -pl domain,application,test-support --no-transfer-progress 2>&1)
    ;;
  integration)
    RESULT=$(mvn verify -pl infrastructure,web --no-transfer-progress 2>&1)
    ;;
  all)
    RESULT=$(mvn verify --no-transfer-progress 2>&1)
    ;;
  *)
    echo "Usage: $0 [unit|integration|all]"
    exit 1
    ;;
esac

EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "STATUS: ALL PASSING"
  echo "$RESULT" | grep -E "Tests run:" | tail -5
else
  echo "STATUS: FAILURES"
  echo ""
  echo "--- Failed Tests ---"
  echo "$RESULT" | grep -E "FAILED|Tests run:.*Failures|Tests run:.*Errors" | grep -v "Failures: 0, Errors: 0"
  echo ""
  echo "--- Exceptions ---"
  echo "$RESULT" | grep -E "Exception|Error:" | grep -v "^\[" | head -20
fi

exit $EXIT_CODE
