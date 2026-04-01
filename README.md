# Claude Code Config

Best-practice configuration for Claude Code CLI with production-ready skills, context-aware rules, safety hooks, and ECC-inspired governance.

Based on [Everything Claude Code (ECC)](https://github.com/affaan-m/everything-claude-code) - battle-tested over 10+ months of daily AI-assisted development.

## Quick Install

```bash
curl -sSL https://raw.githubusercontent.com/techsoft0212/claude-code-config/main/install.sh | bash
```

Or clone manually:
```bash
git clone https://github.com/techsoft0212/claude-code-config.git
cd claude-code-config && bash install.sh
```

## 5 Core Tenets

| # | Tenet | Description |
|---|-------|-------------|
| 1 | **Agent-First** | Delegate tasks to appropriate specialist skills/agents immediately |
| 2 | **Test-Driven** | Establish or update tests BEFORE implementation |
| 3 | **Security-First** | Safeguard inputs, credentials, and defensive configurations |
| 4 | **Immutability** | Favor clear state changes over direct modification |
| 5 | **Plan Before Execute** | Decompose complex modifications into structured steps |

## Skills (9)

| Skill | Command | Description |
|-------|---------|-------------|
| Code Review | `/code-review` | Multi-perspective review (architecture, security, performance, quality) |
| Deep Research | `/deep-research [topic]` | Thorough codebase exploration with multi-agent analysis |
| Explain Code | `/explain-code` | Visual explanations with analogies and ASCII diagrams |
| Security Scan | `/security-scan` | OWASP Top 10 vulnerability audit |
| Refactor | `/refactor [target]` | Smart refactoring with test verification |
| Performance Audit | `/performance-audit` | N+1 queries, memory leaks, bundle size analysis |
| Simplify | `/simplify` | Review changed code for reuse, quality, efficiency |
| Rewrite Prompt | `/rewrite-prompt` | Rewrite unclear prompts for clarity and precision |
| Claude API | `/claude-api` | Build apps with Claude API or Anthropic SDK |

## Skill Selection Protocol

Claude will **automatically check for matching skills** before executing any task. If a skill matches, it is invoked FIRST before doing manual work.

## Context-Aware Rules (4)

Rules activate automatically based on file paths:

| Rule | Activates For |
|------|---------------|
| `testing.md` | `*.test.*`, `*.spec.*`, `__tests__/` |
| `api-development.md` | `src/api/`, `routes/`, `controllers/` |
| `frontend.md` | `*.tsx`, `*.jsx`, `components/` |
| `devops.md` | `Dockerfile`, `.github/`, `k8s/`, `terraform/` |

## Safety Hooks

- **block-destructive.sh** - Blocks `rm -rf /`, force push to main/master, `git reset --hard`, `DROP TABLE`
- **log-commands.sh** - Logs all bash commands to `~/.claude/bash-commands.log`

## Settings

Pre-configured `settings.json` with:
- Security deny rules (blocks reading `.env`, SSH keys, AWS credentials, etc.)
- Auto-allow for common dev commands (git, npm, pytest, cargo, gh)
- Extended thinking enabled
- Auto memory enabled

## Structure

```
CLAUDE.md                      # Global rules (5 Tenets + Skill Protocol)
.claude/
  settings.json                # Permissions, hooks, model config
  skills/
    code-review/SKILL.md
    deep-research/SKILL.md
    explain-code/SKILL.md
    security-scan/SKILL.md
    refactor/SKILL.md
    performance-audit/SKILL.md
    rewrite-prompt/SKILL.md
    tdd-cycle/SKILL.md
    api-scaffold/SKILL.md
  rules/
    testing.md
    api-development.md
    frontend.md
    devops.md
  hooks/
    block-destructive.sh
    log-commands.sh
```

## Uninstall

```bash
rm -rf ~/.claude/skills ~/.claude/rules ~/.claude/hooks ~/.claude/CLAUDE.md
```

## License

MIT
