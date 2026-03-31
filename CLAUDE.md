# Project Instructions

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

## Security
- Never commit secrets, tokens, or credentials.
- Validate all user input at system boundaries.
- Use parameterized queries for databases.
- Follow OWASP Top 10 guidelines.

## Available Skills
- `/code-review` - Multi-perspective code review
- `/fix-issue [number]` - Fix a GitHub issue end-to-end
- `/deep-research [topic]` - Thorough codebase research
- `/explain-code` - Explain code with diagrams
- `/tdd-cycle` - Test-driven development workflow
- `/security-scan` - OWASP security audit
- `/refactor` - Smart refactoring with safety checks
- `/api-scaffold [name]` - Scaffold REST API endpoints
- `/git-workflow` - Automated git workflow
- `/performance-audit` - Performance analysis and optimization
