#!/bin/bash
# Log all bash commands executed by Claude Code
# Logs to ~/.claude/bash-commands.log

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -n "$COMMAND" ]; then
  echo "[$(date -Iseconds)] $COMMAND" >> "$HOME/.claude/bash-commands.log"
fi

exit 0
