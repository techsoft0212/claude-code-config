---
name: security-scan
description: OWASP Top 10 security audit of the codebase. Scans for injection, auth flaws, XSS, misconfigurations, and more.
context: fork
allowed-tools: Read, Grep, Glob, Bash(git *)
---

# Security Scan

ultrathink

Perform a comprehensive security audit based on OWASP Top 10 (2021).

## Scan Checklist

### A01: Broken Access Control
- Grep for missing auth checks on routes/endpoints
- Check for IDOR vulnerabilities (direct object references)
- Verify CORS configuration
- Check for path traversal patterns

### A02: Cryptographic Failures
- Search for hardcoded secrets, API keys, passwords
- Check encryption algorithms (reject MD5, SHA1 for passwords)
- Verify HTTPS enforcement
- Check for sensitive data in logs

### A03: Injection
- SQL injection: raw queries, string concatenation in SQL
- Command injection: shell exec with user input
- XSS: unescaped output, innerHTML, dangerouslySetInnerHTML
- LDAP, XML, NoSQL injection patterns

### A04: Insecure Design
- Check for rate limiting on auth endpoints
- Verify input validation schemas
- Check for proper error handling (no stack traces in responses)

### A05: Security Misconfiguration
- Default credentials in config files
- Unnecessary features enabled
- Missing security headers
- Debug mode in production configs

### A06: Vulnerable Components
- Check package.json / requirements.txt for known vulnerable packages
- Outdated dependencies with security patches

### A07: Auth Failures
- Weak password policies
- Missing MFA implementation
- Session management issues
- JWT misconfigurations

### A08: Data Integrity Failures
- Deserialization of untrusted data
- Missing integrity checks on updates
- CI/CD pipeline security

### A09: Logging Failures
- Sensitive data in logs
- Missing audit logs for critical operations
- Log injection vulnerabilities

### A10: SSRF
- URL fetching with user-controlled input
- Internal service access patterns

## Output Format

For each finding:
- **Severity**: CRITICAL / HIGH / MEDIUM / LOW / INFO
- **Location**: file:line
- **Description**: What's wrong
- **Impact**: What could happen
- **Remediation**: How to fix it

End with a **Risk Summary** table and prioritized remediation plan.
