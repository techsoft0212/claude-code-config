---
name: deep-research
description: Thorough multi-agent research on a codebase topic. Explores files, traces dependencies, and provides detailed findings.
argument-hint: "[topic]"
context: fork
agent: Explore
allowed-tools: Read, Grep, Glob, Bash(git log *), Bash(git blame *)
---

# Deep Research: $ARGUMENTS

ultrathink

## Research Protocol

### Phase 1: Discovery
- Search for files related to "$ARGUMENTS" using Glob patterns
- Grep for relevant keywords, function names, class names
- Map the dependency graph of relevant modules

### Phase 2: Analysis
- Read each relevant file thoroughly
- Trace the data flow and control flow
- Identify patterns, anti-patterns, and design decisions
- Check git history for context on why things were built this way

### Phase 3: Synthesis
Provide a structured report:

1. **Overview**: What does this system/feature do?
2. **Architecture**: How is it structured? Include ASCII diagrams.
3. **Key Files**: List important files with their responsibilities.
4. **Data Flow**: How does data move through the system?
5. **Dependencies**: What does it depend on? What depends on it?
6. **Design Decisions**: Notable choices and their likely rationale.
7. **Potential Issues**: Any problems, tech debt, or risks identified.
8. **Recommendations**: Suggestions for improvement if applicable.
