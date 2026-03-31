---
paths:
  - "**/*.tsx"
  - "**/*.jsx"
  - "src/components/**"
  - "app/components/**"
  - "pages/**"
---

# Frontend Rules

- Components should be small and focused (single responsibility)
- Use proper semantic HTML elements
- Ensure accessibility: alt text, ARIA labels, keyboard navigation
- Memoize expensive computations (useMemo, useCallback)
- Use lazy loading for routes and heavy components
- Handle loading, error, and empty states
- Avoid inline styles - use CSS modules or styled components
- Keep state as close to where it's used as possible
