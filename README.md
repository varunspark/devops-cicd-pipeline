# DevOps CI/CD Pipeline 🚀

![CI](https://github.com/varunspark/devops-cicd-pipeline/actions/workflows/ci.yml/badge.svg)

A multi-stage pipeline that tests, scans and builds a Node.js app, pushes it to Amazon ECR and promotes the same image through dev, staging and production.

## Pipeline
```mermaid
flowchart LR
    A[Test] --> B[SonarQube] --> C[Image + Trivy + ECR] --> D[Dev] --> E[Staging] -->|manual approval| F[Production]
```
![Stages](docs/stages.png)

## Stages
| Stage | Tool | What it blocks |
|---|---|---|
| Test | ESLint, Node test runner | Lint errors and failing tests |
| SonarQube | SonarQube Cloud | Code that fails the quality gate |
| Image | Docker, Trivy, ECR (OIDC) | Fixable HIGH/CRITICAL vulnerabilities |
| Dev, Staging | kind | Deployments that fail the smoke test |
| Production | GitHub Environments | Releases without approval |

The dev, staging and production stages use temporary kind clusters inside GitHub Actions, not permanent servers.

## Rollback
`git revert <bad-commit>` then `git push`. The pipeline builds, tests and promotes the reverted code.

## Screenshots
![App](docs/app.png)
![Self-healing on a local cluster](docs/self-healing.png)

## Run locally
```bash
npm ci
npm test
docker build -t devops-app .
docker run --rm -p 3000:3000 devops-app
```
