---
name: refactor
description: Smart refactoring with safety checks. Analyzes code smells, suggests improvements, and refactors with test verification.
argument-hint: "[target file or module]"
allowed-tools: Read, Grep, Glob, Edit, Write, Bash(npm *), Bash(pnpm *), Bash(python *), Bash(cargo *), Bash(go *), Bash(git diff *)
---

# Smart Refactor: $ARGUMENTS

## Phase 1: Analyze
1. Read the target code and its tests
2. Identify code smells:
   - Long functions (>50 lines)
   - Deep nesting (>3 levels)
   - Duplicated code
   - God objects / classes doing too much
   - Feature envy (using another class's data excessively)
   - Primitive obsession
   - Long parameter lists (>4 params)
3. Map all callers and dependents using Grep

## Phase 2: Plan
For each identified smell, propose a specific refactoring:
- **Extract Function**: Break long functions into focused units
- **Extract Class**: Split god objects
- **Rename**: Improve naming clarity
- **Simplify Conditionals**: Replace nested ifs with guard clauses
- **Introduce Parameter Object**: Group related params
- **Remove Dead Code**: Delete unused code paths

Present the plan and wait for approval.

## Phase 3: Execute
1. Run existing tests FIRST to establish baseline
2. Apply refactorings one at a time
3. Run tests after EACH change
4. If tests fail, revert the last change
5. Commit each successful refactoring separately

## Phase 4: Verify
- All tests pass
- No behavior changes (same inputs produce same outputs)
- Code metrics improved (fewer lines, less complexity)
- Show before/after comparison with `git diff`
