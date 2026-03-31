---
name: explain-code
description: Explains selected code with visual diagrams, analogies, and step-by-step walkthroughs. Great for onboarding and learning.
allowed-tools: Read, Grep, Glob
---

# Explain Code

When explaining code, follow this structure:

## 1. Analogy
Start with a real-world analogy that makes the concept intuitive.

## 2. Visual Diagram
Draw an ASCII diagram showing the architecture, data flow, or relationships:
```
┌─────────┐    request    ┌──────────┐    query    ┌────────┐
│  Client  │─────────────>│  Server  │────────────>│   DB   │
└─────────┘               └──────────┘             └────────┘
```

## 3. Step-by-Step Walkthrough
Walk through the code line by line or block by block:
- What does each part do?
- Why was it written this way?
- How does it connect to the rest of the system?

## 4. Key Concepts
Highlight important patterns, algorithms, or design decisions used.

## 5. Gotchas
Point out:
- Common mistakes when modifying this code
- Edge cases to be aware of
- Performance implications
- Security considerations

## 6. Related Code
Point to related files and functions that work with this code.
