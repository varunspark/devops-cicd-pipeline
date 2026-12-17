# DevOps CI/CD Pipeline 🚀

![CI](https://github.com/varunspark/devops-cicd-pipeline/actions/workflows/ci.yml/badge.svg)

A multi-stage pipeline that tests, scans and builds a Node.js app, pushes the image to Amazon ECR and promotes it through dev, staging and production.

## Pipeline
```mermaid
flowchart LR
    A[Test] --> B[SonarQube] --> C[Image + Trivy + ECR] --> D[Dev] --> E[Staging] -->|manual approval| F[Production]
```
![Pipeline stages](docs/stages.png)

## Stages
| Stage | Tool | What it blocks |
|---|---|---|
| Test | ESLint, Node test runner | Lint errors and failing tests |
| SonarQube | SonarQube Cloud | Code that fails the quality gate |
| Image | Docker, Trivy, ECR (OIDC) | Fixable HIGH/CRITICAL vulnerabilities |
| Dev and Staging | kind | Deployments that fail the smoke test |
| Production | GitHub Environments | Releases without approval |

Dev, staging and production use temporary kind clusters inside GitHub Actions, not permanent servers.

## Security gate in action
A pull request using an old base image was blocked by Trivy before it could be merged or deployed.

![Trivy blocking a vulnerable image](docs/trivy-failed.png)

## Rollback
**On a cluster:** `kubectl rollout undo deployment/devops-app` returns to the previous version.

**In GitHub Actions:** open an older successful run and re-run its `production` job. It redeploys the image saved by that run, for as long as GitHub keeps the file.

![Rollback after a bad release](docs/rollback.png)


## Screenshots
### Running app
![App](docs/app.png)
### Self-healing on a local cluster
![Self-healing](docs/self-healing.png)

## Run locally
```bash
npm ci
npm test
docker build -t devops-app .
docker run --rm -p 3000:3000 devops-app
```
