# DevOps CI/CD Pipeline 🚀

![CI](https://github.com/varunspark/devops-cicd-pipeline/actions/workflows/ci.yml/badge.svg)

A small Node.js app with automated testing, a container build and a security scan, running on a local Kubernetes cluster.

## Architecture
```mermaid
flowchart LR
    A[Code push] --> B[GitHub Actions]
    B --> C[Test]
    C --> D[Docker build]
    D --> E[Trivy scan]
    A -. manual deploy .-> F[Local Kubernetes<br/>2 replicas]
```

## Tools
| Tool | Why I used it |
|---|---|
| Node.js | Small web app and built-in test runner |
| Docker | Same environment everywhere |
| GitHub Actions | Runs checks on every push |
| Trivy | Fails the build on fixable HIGH/CRITICAL vulnerabilities |
| Kubernetes (kind) | Keeps 2 copies of the app running |

## Screenshots
### Running app
![App](docs/app.png)
### Green pipeline
![Pipeline](docs/pipeline.png)
### Self-healing: a deleted pod is replaced
![Self-healing](docs/self-healing.png)

## Run it
```bash
npm test
docker build -t devops-app:v1 .
docker save devops-app:v1 | docker exec -i learn-control-plane ctr -n k8s.io images import -
kubectl apply -f k8s/app.yml
kubectl port-forward service/devops-app 8080:8080
```
The image import line is for a kind cluster named `learn`.

## What I learned
- Resolving a Git merge conflict
- Loading a local image into a kind cluster
- How Kubernetes restores the desired number of pods

## Cleanup
`kubectl delete -f k8s/app.yml`

## Security gate in action
A pull request using an old base image was blocked by Trivy before it could be merged or deployed.

![Trivy blocking a vulnerable image](docs/trivy-failed.png)
