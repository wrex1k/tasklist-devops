# TaskList CI/CD

Builds, publishes and deploys TaskList using Tekton Pipelines.

## Tasks

| Task | Purpose |
|---|---|
| git-clone | Clones the source repository |
| build-image | Builds and pushes an image using Kaniko |
| helm-deploy | Deploys the application using Helm |

## Configuration

| Parameter | Default | Meaning |
|---|---|---|
| `repository` | TaskList GitHub repository | Source repository |
| `revision` | `main` | Git branch, tag or commit |
| `version` | Required | Image tag and APP_VERSION |

## Requirements

- Kubernetes with Tekton Pipelines
- Default StorageClass
- Namespace `tasklist`
- Docker Hub credentials in the `dockerhub-auth` Secret. It must contain usable
  registry credentials (not only a local Docker credential-store reference).

## Installation

```bash
kubectl apply -f tekton/serviceaccount.yaml -n tasklist
kubectl apply -f tekton/rbac.yaml -n tasklist
kubectl apply -f tekton/tasks.yaml -n tasklist
kubectl apply -f tekton/pipeline.yaml -n tasklist
```

## Running the pipeline

```bash
kubectl create -f tekton/pipelinerun.yaml -n tasklist
kubectl get pipelineruns -n tasklist
```

## Notes

- Kaniko builds images without a Docker daemon.
- The `build-image` Task mounts `dockerhub-auth` at `/kaniko/.docker`; do not
  also attach it to the `tasklist-pipeline` ServiceAccount, as Tekton would
  initialize the same credentials separately.
- Kubernetes access uses a ServiceAccount and namespace-scoped RBAC.
- Tasks share source files through a PVC workspace.
- APP_VERSION is derived from the image tag.
- Builds run sequentially to reduce resource usage.
