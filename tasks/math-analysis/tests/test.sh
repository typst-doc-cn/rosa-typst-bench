#!/bin/sh
set -u
LOG=${LOG_DIR:-/logs/verifier}; mkdir -p "$LOG"
python3 "$(dirname "$0")/verify.py" /work "$LOG/reward.json" || printf '{"reward": 0}\n' > "$LOG/reward.json"
exit 0
