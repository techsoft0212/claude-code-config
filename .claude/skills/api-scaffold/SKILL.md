---
name: api-scaffold
description: Scaffold REST API endpoints with CRUD operations, validation, error handling, and tests. Detects framework automatically.
argument-hint: "[resource-name]"
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Edit, Write, Bash(npm *), Bash(pnpm *), Bash(python *), Bash(cargo *), Bash(go *)
---

# API Scaffold: $ARGUMENTS

## Step 1: Detect Framework
Analyze the project to determine:
- Language (TypeScript, Python, Go, Rust, etc.)
- Framework (Express, Fastify, FastAPI, Django, Gin, Axum, etc.)
- Existing patterns (folder structure, naming conventions, middleware)
- Database (Prisma, SQLAlchemy, GORM, Diesel, etc.)
- Validation library in use

## Step 2: Generate Schema/Model
- Create the data model for "$ARGUMENTS"
- Include appropriate field types and constraints
- Add database migration if applicable

## Step 3: Generate CRUD Endpoints
Following existing project patterns, create:

| Method | Path | Description |
|--------|------|-------------|
| GET | /$ARGUMENTS | List all (with pagination) |
| GET | /$ARGUMENTS/:id | Get by ID |
| POST | /$ARGUMENTS | Create new |
| PUT | /$ARGUMENTS/:id | Update |
| DELETE | /$ARGUMENTS/:id | Delete |

Each endpoint should include:
- Input validation
- Error handling (400, 404, 500)
- Proper HTTP status codes
- Response formatting consistent with existing API

## Step 4: Generate Tests
- Unit tests for each endpoint
- Edge cases: invalid input, not found, duplicate
- Integration test with database

## Step 5: Register Routes
- Add routes to the router/app configuration
- Follow existing pattern for route registration
