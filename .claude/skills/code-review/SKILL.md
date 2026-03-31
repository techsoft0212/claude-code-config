---
name: code-review
description: Multi-perspective code review analyzing architecture, security, performance, and code quality. Spawns parallel analysis agents.
allowed-tools: Read, Grep, Glob, Bash(git diff *), Bash(git log *)
context: fork
---

# Multi-Perspective Code Review

Perform a comprehensive code review from 4 perspectives. Analyze the changes thoroughly.

## Get the diff
!`git diff HEAD~1 --stat`
!`git diff HEAD~1`

## Review Perspectives

### 1. Architecture Review
- Does the change follow existing patterns?
- Are abstractions appropriate?
- Is the dependency direction correct?
- Any circular dependencies introduced?

### 2. Security Review
- Input validation present?
- SQL injection, XSS, CSRF risks?
- Secrets or credentials exposed?
- Authentication/authorization correct?
- OWASP Top 10 compliance?

### 3. Performance Review
- Any N+1 query patterns?
- Unnecessary re-renders (frontend)?
- Memory leaks possible?
- Algorithmic complexity appropriate?
- Missing indexes for DB queries?

### 4. Code Quality Review
- Naming conventions followed?
- Functions focused (single responsibility)?
- Error handling adequate?
- Tests cover edge cases?
- Dead code introduced?

## Output Format

For each perspective, provide:
- **Rating**: PASS / WARN / FAIL
- **Findings**: Specific issues with file:line references
- **Suggestions**: Concrete improvements

End with an **Overall Assessment** and priority-ordered action items.
