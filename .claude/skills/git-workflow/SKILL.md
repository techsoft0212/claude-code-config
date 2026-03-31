---
name: git-workflow
description: Automated git workflow - creates branch, commits with conventional format, and opens PR with description.
argument-hint: "[branch-type/description]"
disable-model-invocation: true
allowed-tools: Bash(git *), Bash(gh *)
---

# Git Workflow: $ARGUMENTS

## Step 1: Create Branch
- Parse the branch type from argument (feat, fix, refactor, docs, test, chore)
- Create a descriptive branch name: `type/short-description`
- Branch from the latest main/master

```
git checkout main && git pull
git checkout -b $ARGUMENTS
```

## Step 2: Stage and Commit
- Review all changes with `git diff`
- Stage related files together (not `git add .`)
- Write conventional commit messages:
  - `feat: add user authentication`
  - `fix: resolve race condition in queue processor`
  - `refactor: extract validation into shared module`
- One logical change per commit

## Step 3: Push and Create PR
- Push the branch to remote
- Create a PR using `gh pr create` with:
  - Clear title (under 70 chars)
  - Summary section with bullet points
  - Test plan section
  - Link to related issues

## PR Template
```
## Summary
- [What changed and why]

## Test Plan
- [ ] Unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed

## Related Issues
Closes #[issue-number]
```
