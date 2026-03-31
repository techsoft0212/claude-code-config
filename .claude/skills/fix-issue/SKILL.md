---
name: fix-issue
description: Fix a GitHub issue end-to-end - read, understand, implement, test, and commit. Usage /fix-issue [issue-number]
argument-hint: "[issue-number]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Edit, Write, Bash(git *), Bash(gh *), Bash(npm *), Bash(pnpm *), Bash(python *)
---

# Fix GitHub Issue $ARGUMENTS

## Step 1: Understand the Issue
!`gh issue view $ARGUMENTS`

Read the issue description, comments, and any linked PRs. Understand:
- What is the expected behavior?
- What is the actual behavior?
- Steps to reproduce

## Step 2: Investigate
- Find the relevant code using Grep and Glob
- Read related files to understand the context
- Check git blame for recent changes to affected areas
- Identify the root cause

## Step 3: Implement the Fix
- Make the minimal change needed to fix the issue
- Follow existing code patterns and conventions
- Do not refactor unrelated code

## Step 4: Write Tests
- Add or update tests covering the fix
- Include test for the original bug reproduction
- Ensure all existing tests still pass

## Step 5: Verify
- Run the test suite
- Manually verify the fix addresses the issue

## Step 6: Commit
- Create a descriptive commit message referencing the issue
- Format: `fix: description (closes #$ARGUMENTS)`
- Stage only relevant files
