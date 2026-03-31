---
name: performance-audit
description: Performance analysis and optimization recommendations. Checks for N+1 queries, memory leaks, algorithmic issues, and bundle size.
context: fork
agent: Explore
allowed-tools: Read, Grep, Glob, Bash(git *), Bash(npm *), Bash(pnpm *)
---

# Performance Audit

ultrathink

## Analysis Areas

### 1. Database & Queries
- N+1 query patterns (loops with individual queries)
- Missing indexes on frequently queried columns
- Unoptimized joins or subqueries
- Large result sets without pagination
- Missing connection pooling

### 2. Memory & Resources
- Memory leaks (event listeners not cleaned up, growing arrays)
- Large object retention
- Missing stream processing for large data
- Unbounded caches

### 3. Algorithm & Data Structures
- O(n^2) or worse operations on large datasets
- Unnecessary sorting or filtering
- Missing memoization for expensive computations
- Redundant data transformations

### 4. Frontend (if applicable)
- Unnecessary re-renders
- Missing React.memo / useMemo / useCallback
- Large bundle sizes (check for tree-shaking issues)
- Missing lazy loading / code splitting
- Unoptimized images
- Missing virtualization for long lists

### 5. Network & I/O
- Sequential requests that could be parallel
- Missing caching (HTTP cache headers, application cache)
- Large payloads without compression
- Missing pagination on API responses

### 6. Concurrency
- Blocking operations on main thread
- Missing async/await or Promise.all for parallel work
- Race conditions
- Missing debounce/throttle on frequent events

## Output Format

| Priority | Area | Issue | File:Line | Impact | Fix |
|----------|------|-------|-----------|--------|-----|
| P0 | ... | ... | ... | ... | ... |

End with:
- **Quick Wins**: Changes that are easy and high-impact
- **Medium Effort**: Moderate changes with good returns
- **Long Term**: Architectural changes for future consideration
