#!/usr/bin/env bash
set -u

mkdir -p /logs/verifier

pytest /tests/test_outputs.py -rA
status=$?

if [ "$status" -eq 0 ]; then
  echo "1.0" > /logs/verifier/reward.txt
  cat > /logs/verifier/ctrf.json <<'EOF'
{
  "results": {
    "tool": {
      "name": "pytest-verifier"
    },
    "summary": {
      "tests": 1,
      "passed": 1,
      "failed": 0,
      "skipped": 0
    },
    "tests": [
      {
        "name": "test_outputs",
        "status": "passed"
      }
    ]
  }
}
EOF
else
  echo "0.0" > /logs/verifier/reward.txt
  cat > /logs/verifier/ctrf.json <<'EOF'
{
  "results": {
    "tool": {
      "name": "pytest-verifier"
    },
    "summary": {
      "tests": 1,
      "passed": 0,
      "failed": 1,
      "skipped": 0
    },
    "tests": [
      {
        "name": "test_outputs",
        "status": "failed"
      }
    ]
  }
}
EOF
fi

exit 0