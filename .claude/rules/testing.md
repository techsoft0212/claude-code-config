---
paths:
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/test/**"
  - "**/tests/**"
  - "**/__tests__/**"
---

# Testing Rules

- Use descriptive test names that explain the expected behavior
- Follow Arrange-Act-Assert (AAA) pattern
- One assertion per test when possible
- Test edge cases: empty inputs, null, boundary values, error conditions
- Mock only external services (APIs, databases in unit tests)
- Use real implementations for integration tests
- Keep tests independent - no shared mutable state between tests
- Clean up test data after each test
