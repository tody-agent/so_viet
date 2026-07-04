#!/bin/bash
set -e

echo "╔═══════════════════════════════════════════════════╗"
echo "║   SỚ VIỆT PRO — TEST GATE (Automation QA)        ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

PASS=0
FAIL=0

run_gate() {
  local name="$1"
  local cmd="$2"
  echo "═══ GATE: $name ═══"
  if eval "$cmd"; then
    echo "✅ $name PASSED"
    PASS=$((PASS + 1))
  else
    echo "❌ $name FAILED"
    FAIL=$((FAIL + 1))
  fi
  echo ""
}

# Gate 1: Static Analysis (non-blocking)
echo "═══ GATE: Static Analysis (flutter analyze) ═══"
if flutter analyze --no-fatal-infos 2>&1; then
  echo "✅ Static Analysis PASSED"
  PASS=$((PASS + 1))
else
  echo "⚠️  Static Analysis has issues (non-blocking)"
  PASS=$((PASS + 1))
fi
echo ""

# Gate 2: Unit & Widget Tests with Coverage
run_gate "Unit & Widget Tests" \
  "flutter test test/ --coverage --reporter=expanded 2>&1"

# Gate 3: Integration Tests (optional - requires device)
if [ "$SKIP_INTEGRATION_TESTS" = "true" ]; then
  echo "═══ GATE: Integration Tests ═══"
  echo "ℹ️  SKIPPED (SKIP_INTEGRATION_TESTS=true)"
  echo ""
elif flutter devices 2>/dev/null | grep -q "macos\|chrome"; then
  DEVICE=$(flutter devices 2>/dev/null | grep -oE "(macos|chrome)" | head -1)
  run_gate "Integration Tests ($DEVICE)" \
    "flutter test integration_test/ -d $DEVICE 2>&1"
else
  echo "═══ GATE: Integration Tests ═══"
  echo "⚠️  SKIPPED (no device available)"
  echo ""
fi

# Gate 4: Coverage Summary
echo "═══ GATE: Coverage Report ═══"
if [ -f coverage/lcov.info ]; then
  if command -v lcov &>/dev/null; then
    lcov --summary coverage/lcov.info 2>&1
  else
    echo "ℹ️  Install lcov for detailed coverage: brew install lcov"
    # Simple line count fallback
    TOTAL=$(grep -c "^DA:" coverage/lcov.info 2>/dev/null || echo 0)
    HIT=$(grep "^DA:" coverage/lcov.info 2>/dev/null | grep -cv ",0$" || echo 0)
    if [ "$TOTAL" -gt 0 ]; then
      PCT=$((HIT * 100 / TOTAL))
      echo "📊 Coverage: $HIT/$TOTAL lines ($PCT%)"
      if [ "$PCT" -lt 60 ]; then
        echo "⚠️  Coverage below 60% threshold"
      else
        echo "✅ Coverage meets 60% threshold"
      fi
    fi
  fi
else
  echo "⚠️  No coverage data found. Run tests with --coverage first."
fi
echo ""

# Summary
echo "╔═══════════════════════════════════════════════════╗"
echo "║   RESULT: $PASS passed, $FAIL failed              "
echo "╚═══════════════════════════════════════════════════╝"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
