# Project Instructions

## Five Core Tenets (from ECC Philosophy)
1. **Agent-First** - Delegate tasks to appropriate specialist skills/agents immediately
2. **Test-Driven** - Establish or update tests BEFORE implementation
3. **Security-First** - Safeguard inputs, credentials, and defensive configurations
4. **Immutability** - Favor clear state changes over direct modification
5. **Plan Before Execute** - Decompose complex modifications into structured steps

## Development Philosophy
- Write simple, readable code. No premature abstraction.
- Replace, don't deprecate. Remove old code instead of wrapping it.
- No speculative features. Build what's needed now.
- Prefer composition over inheritance.
- Functions should do one thing well. Max ~50 lines.

## Code Quality
- Always run linter before committing.
- Write tests for new features and bug fixes.
- Keep functions focused: single responsibility principle.
- Use descriptive variable/function names. No abbreviations.
- Handle errors at system boundaries. Trust internal code.
- No TODO comments in committed code - create issues instead.

## Git Workflow
- Conventional commits: `feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `chore:`
- One logical change per commit.
- Branch naming: `feat/description`, `fix/description`, `refactor/description`
- Always create PR for review before merging to main.

## Language Toolchains
- **Python**: `uv` (packages), `ruff` (lint+format), `pytest` (test)
- **Node/TypeScript**: `pnpm` (packages), `eslint` (lint), `vitest` or `jest` (test)
- **Rust**: `cargo clippy` (lint), `cargo test` (test), `cargo fmt` (format)
- **Go**: `golangci-lint` (lint), `go test` (test), `gofmt` (format)

## Testing
- Test behavior, not implementation.
- Use real dependencies where possible. Mock only external services.
- Name tests descriptively: `test_should_return_error_when_input_invalid`
- 80%+ test coverage minimum. 100% for financial/auth/security code.
- Test edge cases: null/undefined, empty collections, invalid types, boundary values, error paths.

## Security
- Never commit secrets, tokens, or credentials. ALWAYS use env vars or secret manager.
- Validate all user input at system boundaries.
- Use parameterized queries for databases.
- Follow OWASP Top 10 guidelines.
- Check: hardcoded credentials, SQL injection, XSS, path traversal, CSRF, auth bypasses.
- Never use `--no-verify` to skip git hooks.

## Skill Selection Protocol
IMPORTANT: Before executing ANY task, check the available skills below and use the most appropriate one.
If a skill matches the task, invoke it FIRST before doing manual work.

## Available Skills
- `/code-review` - Multi-perspective code review (architecture, security, performance, quality)
- `/deep-research [topic]` - Thorough multi-agent codebase research
- `/explain-code` - Explain code with visual diagrams and step-by-step walkthroughs
- `/security-scan` - OWASP Top 10 security audit
- `/refactor` - Smart refactoring with safety checks and test verification
- `/performance-audit` - Performance analysis and optimization recommendations
- `/simplify` - Review changed code for reuse, quality, efficiency
- `/rewrite-prompt` - Rewrite unclear prompts for clarity and precision
- `/claude-api` - Build apps with Claude API or Anthropic SDK
