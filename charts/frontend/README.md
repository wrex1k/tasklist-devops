# Frontend Helm chart

Deploys the TaskList web UI to Kubernetes.

## Configuration

| Parameter | Default | Meaning |
|---|---|---|
| `replicaCount` | `2` | Number of replicas |
| `image.repository` | `wrex1k/tasklist-frontend` | Docker image repository |
| `image.tag` | `1.0.0` | Image tag and APP_VERSION |
| `image.pullPolicy` | `IfNotPresent` | Image pull policy |
| `backendUrl` | `http://tasklist-backend:8080` | Backend service URL |
| `service.type` | `NodePort` | Kubernetes service type |
| `service.port` | `3000` | Application port |
| `service.nodePort` | `30080` | External NodePort |
| `resources.requests` | CPU: 50m, RAM: 64Mi | Resource requests |
| `resources.limits` | CPU: 500m, RAM: 256Mi | Resource limits |

## Deployment

```bash
helm upgrade --install tasklist-frontend ./charts/frontend -n tasklist
```

## Access

```bash
minikube service tasklist-frontend -n tasklist --url
```

## Health checks

- Liveness: `/`
- Readiness: `/`

## Notes

- `BACKEND_URL` points to the internal backend service.
- `APP_VERSION` is derived from the image tag.
- The service type can be changed through `values.yaml`.