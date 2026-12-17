# DevOps CI/CD Pipeline 🚀

![CI](https://github.com/varunspark/devops-cicd-pipeline/actions/workflows/ci.yml/badge.svg)

A small web app that I am taking from my laptop to an automated pipeline.

## Progress
- [x] Web app
- [x] Tests
- [x] Docker
- [x] GitHub Actions
- [x] Security scan
- [ ] Kubernetes

## Run it
`node server.js`, then open http://localhost:3000

## Run with Docker
```bash
docker build -t devops-app .
docker run --rm -p 3000:3000 devops-app
```
