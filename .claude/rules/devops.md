---
paths:
  - "Dockerfile*"
  - "docker-compose*"
  - ".github/**"
  - ".gitlab-ci*"
  - "Jenkinsfile"
  - "terraform/**"
  - "k8s/**"
  - "kubernetes/**"
---

# DevOps Rules

- Use multi-stage Docker builds to minimize image size
- Never run containers as root
- Pin dependency versions in Dockerfiles
- Use health checks for all services
- Store secrets in environment variables or secret managers, never in code
- Use infrastructure as code (Terraform, Pulumi)
- Implement CI/CD with proper stages: lint, test, build, deploy
- Use rolling deployments with health checks
- Always have a rollback strategy
