#!/bin/bash
# Block destructive commands hook
# Prevents accidental rm -rf, force push to main, and other dangerous operations

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  exit 0
fi

# Block rm -rf on dangerous paths
if echo "$COMMAND" | grep -qE 'rm\s+(-[a-zA-Z]*f[a-zA-Z]*\s+|--force\s+)?(\/|~|\$HOME|\.\.)'; then
  echo "BLOCKED: Destructive rm command on sensitive path: $COMMAND"
  exit 2
fi

# Block force push to main/master
if echo "$COMMAND" | grep -qE 'git\s+push\s+.*--force.*\s+(main|master)'; then
  echo "BLOCKED: Force push to main/master is not allowed: $COMMAND"
  exit 2
fi

if echo "$COMMAND" | grep -qE 'git\s+push\s+-f\s+.*\s+(main|master)'; then
  echo "BLOCKED: Force push to main/master is not allowed: $COMMAND"
  exit 2
fi

# Block git reset --hard without confirmation
if echo "$COMMAND" | grep -qE 'git\s+reset\s+--hard'; then
  echo "WARNING: git reset --hard detected. This will discard uncommitted changes."
  exit 2
fi

# Block dropping database tables
if echo "$COMMAND" | grep -qiE 'drop\s+(table|database|schema)'; then
  echo "BLOCKED: DROP TABLE/DATABASE command detected: $COMMAND"
  exit 2
fi

exit 0
