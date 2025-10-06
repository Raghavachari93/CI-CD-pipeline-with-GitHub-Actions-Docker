# Project 30 — CI/CD pipeline with GitHub Actions + Docker

This demo shows a full CI/CD flow:
- Run unit tests (pytest)
- Build multi-stage Docker image
- Push image to Docker Hub (tags: latest + commit SHA)

## Quick start (local)

1. Build image:
   ```bash
   docker build -t ci-cd-pipeline-app:local .

