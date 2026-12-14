# MongoDB Helm chart

Deploys MongoDB for the TaskList application.

## Configuration

| Parameter | Default | Meaning |
|---|---|---|
| `replicaCount` | `1` | Number of replicas |
| `image.repository` | `mongo` | Official MongoDB image |
| `image.tag` | `7` | MongoDB version |
| `image.pullPolicy` | `IfNotPresent` | Image pull policy |
| `service.type` | `ClusterIP` | Internal service type |
| `service.port` | `27017` | Database port |
| `resources.requests` | CPU: 100m, RAM: 256Mi | Resource requests |
| `resources.limits` | CPU: 500m, RAM: 768Mi | Resource limits |

## Deployment

```bash
helm upgrade --install tasklist-mongodb ./charts/mongodb -n tasklist
```

## Health checks

- Liveness: TCP port 27017
- Readiness: TCP port 27017

## Notes

- Credentials are generated automatically and stored in a Kubernetes Secret.
- Existing credentials are reused during upgrades.
- Storage uses `emptyDir`. Data is lost when the pod is replaced.
- Only one replica is supported.