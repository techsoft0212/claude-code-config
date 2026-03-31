---
name: tdd-cycle
description: Test-Driven Development workflow - Red/Green/Refactor cycle. Writes failing tests first, then implements, then refactors.
argument-hint: "[feature-description]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Edit, Write, Bash(npm *), Bash(pnpm *), Bash(python *), Bash(cargo *), Bash(go *)
---

# TDD Cycle: $ARGUMENTS

## Phase 1: RED - Write Failing Tests

1. Understand the requirement: "$ARGUMENTS"
2. Design the test cases:
   - Happy path
   - Edge cases
   - Error conditions
3. Write the tests FIRST
4. Run tests - they MUST fail (red)
5. If tests pass, the tests are wrong - they should test new behavior

## Phase 2: GREEN - Make Tests Pass

1. Write the MINIMUM code to make all tests pass
2. Do not optimize or clean up yet
3. Do not add features beyond what tests require
4. Run tests - they MUST all pass (green)
5. If any test fails, fix the implementation (not the test)

## Phase 3: REFACTOR - Clean Up

1. Now refactor the implementation:
   - Remove duplication
   - Improve naming
   - Extract functions if needed
   - Optimize performance
2. Run tests after EACH refactoring step
3. Tests must stay green throughout
4. If tests break, undo the last refactor step

## Completion Checklist
- [ ] All tests pass
- [ ] Code is clean and readable
- [ ] No unnecessary complexity
- [ ] Test names are descriptive
