#!/bin/bash
set -e

# Claude Code Configuration Installer
# Usage: curl -sSL https://raw.githubusercontent.com/techsoft0212/claude-code-config/main/install.sh | bash

REPO="https://github.com/techsoft0212/claude-code-config.git"
TEMP_DIR=$(mktemp -d)
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backups/$(date +%s)"

echo "========================================"
echo "  Claude Code Config Installer v2"
echo "  by techsoft0212"
echo "  Based on ECC (Everything Claude Code)"
echo "========================================"
echo ""

# Clone repo
echo "[1/6] Downloading configuration..."
git clone --depth 1 "$REPO" "$TEMP_DIR" 2>/dev/null
echo "  Done."

# Backup existing config
echo "[2/6] Backing up existing configuration..."
mkdir -p "$BACKUP_DIR"
if [ -f "$CLAUDE_DIR/settings.json" ]; then
  cp "$CLAUDE_DIR/settings.json" "$BACKUP_DIR/settings.json.bak"
  echo "  Backed up settings.json"
fi
if [ -d "$CLAUDE_DIR/skills" ]; then
  cp -r "$CLAUDE_DIR/skills" "$BACKUP_DIR/skills.bak"
  echo "  Backed up skills/"
fi
if [ -d "$CLAUDE_DIR/rules" ]; then
  cp -r "$CLAUDE_DIR/rules" "$BACKUP_DIR/rules.bak"
  echo "  Backed up rules/"
fi
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
  cp "$CLAUDE_DIR/CLAUDE.md" "$BACKUP_DIR/CLAUDE.md.bak"
  echo "  Backed up CLAUDE.md"
fi
echo "  Backups saved to: $BACKUP_DIR"

# Install skills
echo "[3/6] Installing skills..."
mkdir -p "$CLAUDE_DIR/skills"
cp -r "$TEMP_DIR/.claude/skills/"* "$CLAUDE_DIR/skills/" 2>/dev/null || true
SKILL_COUNT=$(find "$CLAUDE_DIR/skills" -name "SKILL.md" | wc -l)
echo "  Installed $SKILL_COUNT skills"

# Install rules
echo "[4/6] Installing rules..."
mkdir -p "$CLAUDE_DIR/rules"
cp -r "$TEMP_DIR/.claude/rules/"* "$CLAUDE_DIR/rules/" 2>/dev/null || true
RULE_COUNT=$(find "$CLAUDE_DIR/rules" -name "*.md" | wc -l)
echo "  Installed $RULE_COUNT rules"

# Install hooks
echo "[5/6] Installing hooks and settings..."
mkdir -p "$CLAUDE_DIR/hooks"
cp -r "$TEMP_DIR/.claude/hooks/"* "$CLAUDE_DIR/hooks/" 2>/dev/null || true
chmod +x "$CLAUDE_DIR/hooks/"*.sh 2>/dev/null || true

# Merge settings (preserve existing model setting)
if [ -f "$CLAUDE_DIR/settings.json" ]; then
  echo "  settings.json already exists - skipping (see $TEMP_DIR/.claude/settings.json for reference)"
else
  cp "$TEMP_DIR/.claude/settings.json" "$CLAUDE_DIR/settings.json"
  echo "  Installed settings.json"
fi

# Install CLAUDE.md
echo "[6/6] Installing CLAUDE.md with ECC rules..."
cp "$TEMP_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
echo "  Installed CLAUDE.md (5 Core Tenets + Skill Selection Protocol)"

# Cleanup
rm -rf "$TEMP_DIR"

echo ""
echo "========================================"
echo "  Installation complete!"
echo "========================================"
echo ""
echo "5 Core Tenets (ECC Philosophy):"
echo "  1. Agent-First     - Delegate to specialist skills"
echo "  2. Test-Driven     - Tests BEFORE implementation"
echo "  3. Security-First  - Validate inputs, no hardcoded secrets"
echo "  4. Immutability    - Clear state changes"
echo "  5. Plan Before Execute - Structured decomposition"
echo ""
echo "Available Skills:"
echo "  /code-review       - Multi-perspective code review"
echo "  /deep-research     - Thorough codebase research"
echo "  /explain-code      - Explain code with diagrams"
echo "  /security-scan     - OWASP security audit"
echo "  /refactor          - Smart refactoring"
echo "  /performance-audit - Performance analysis"
echo "  /simplify          - Code quality review"
echo "  /rewrite-prompt    - Rewrite prompts for clarity"
echo "  /claude-api        - Claude API/SDK integration"
echo ""
echo "Context-Aware Rules:"
echo "  testing.md         - Active for test files"
echo "  api-development.md - Active for API routes"
echo "  frontend.md        - Active for React/JSX files"
echo "  devops.md          - Active for Docker/CI/K8s files"
echo ""
echo "Safety Hooks:"
echo "  block-destructive  - Prevents rm -rf, force push to main"
echo "  log-commands       - Logs all bash commands"
echo ""
echo "Backup location: $BACKUP_DIR"
echo ""
echo "To uninstall: rm -rf ~/.claude/skills ~/.claude/rules ~/.claude/hooks"
echo "  and restore from backup: $BACKUP_DIR"
