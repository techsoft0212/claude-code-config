# Claude Code Config

Best-practice configuration for Claude Code CLI with 10 production-ready skills, context-aware rules, and safety hooks.

## Quick Install

```bash
curl -sSL https://raw.githubusercontent.com/techsoft0212/claude-code-config/main/install.sh | bash
```

Or clone manually:
```bash
git clone https://github.com/techsoft0212/claude-code-config.git
cd claude-code-config && bash install.sh
```

## Skills (10)

| Skill | Command | Description |
|-------|---------|-------------|
| Code Review | `/code-review` | Multi-perspective review (architecture, security, performance, quality) |
| Fix Issue | `/fix-issue [#]` | Fix GitHub issue end-to-end with tests |
| Deep Research | `/deep-research [topic]` | Thorough codebase exploration with diagrams |
| Explain Code | `/explain-code` | Visual explanations with analogies and ASCII diagrams |
| TDD Cycle | `/tdd-cycle [feature]` | Red/Green/Refactor test-driven development |
| Security Scan | `/security-scan` | OWASP Top 10 vulnerability audit |
| Refactor | `/refactor [target]` | Smart refactoring with test verification |
| API Scaffold | `/api-scaffold [name]` | Generate CRUD endpoints, validation, tests |
| Git Workflow | `/git-workflow [type/desc]` | Branch, commit, and PR automation |
| Performance Audit | `/performance-audit` | N+1 queries, memory leaks, bundle size analysis |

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
.claude/
├── settings.json          # Permissions, hooks, model config
├── skills/
│   ├── code-review/       # Multi-perspective code review
│   ├── fix-issue/         # GitHub issue fixer
│   ├── deep-research/     # Codebase research
│   ├── explain-code/      # Code explainer
│   ├── tdd-cycle/         # Test-driven development
│   ├── security-scan/     # OWASP security audit
│   ├── refactor/          # Smart refactoring
│   ├── api-scaffold/      # REST API generator
│   ├── git-workflow/      # Git automation
│   └── performance-audit/ # Performance analyzer
├── rules/
│   ├── testing.md         # Testing conventions
│   ├── api-development.md # API design rules
│   ├── frontend.md        # Frontend/React rules
│   └── devops.md          # DevOps/Docker/CI rules
└── hooks/
    ├── block-destructive.sh  # Safety guard
    └── log-commands.sh       # Command logger
```

## Uninstall

```bash
rm -rf ~/.claude/skills ~/.claude/rules ~/.claude/hooks
```

## License

MIT
