---
paths:
  - "src/api/**"
  - "app/api/**"
  - "routes/**"
  - "controllers/**"
  - "handlers/**"
---

# API Development Rules

- All endpoints must validate input (use schema validation)
- Return consistent error format: `{ "error": { "code": "...", "message": "..." } }`
- Use proper HTTP status codes (200, 201, 400, 401, 403, 404, 500)
- Implement pagination for list endpoints (limit/offset or cursor)
- Include rate limiting on public endpoints
- Log request/response for debugging (exclude sensitive data)
- Version APIs when making breaking changes
- Document endpoints with OpenAPI/Swagger
