# Backend Helm chart

Deploys the TaskList REST API to Kubernetes.

## Configuration

| Parameter | Default | Meaning |
|---|---|---|
| `replicaCount` | `2` | Number of replicas |
| `image.repository` | `wrex1k/tasklist-backend` | Docker image repository |
| `image.tag` | `1.0.0` | Image tag and APP_VERSION |
| `image.pullPolicy` | `IfNotPresent` | Image pull policy |
| `mongoSecretName` | `tasklist-mongodb-auth` | Secret containing MONGO_URL |
| `service.type` | `ClusterIP` | Internal service type |
| `service.port` | `8080` | API port |
| `resources.requests` | CPU: 50m, RAM: 64Mi | Resource requests |
| `resources.limits` | CPU: 500m, RAM: 256Mi | Resource limits |

## Deployment

```bash
helm upgrade --install tasklist-backend ./charts/backend -n tasklist
```

## Health checks

- Liveness: `/healthz`
- Readiness: `/api/info`, checks `databaseConnected`

The supplied API does not implement `/readyz`.

## Notes

- `MONGO_URL` is loaded from a Kubernetes Secret.
- `INSTANCE_NAME` is set to the pod name.
- `APP_VERSION` is derived from the image tag.