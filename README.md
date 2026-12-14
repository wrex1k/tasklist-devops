<div align="center">

# TaskList
### ONPK | Cloud-native DevOps project

Three-tier task manager packaged and deployed with a complete DevOps toolchain.

<img src="https://img.shields.io/badge/Node.js-22-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js 22"/>
<img src="https://img.shields.io/badge/Express-4.21-000000?style=for-the-badge&logo=express&logoColor=white" alt="Express 4.21"/>
<img src="https://img.shields.io/badge/MongoDB-7-47A248?style=for-the-badge&logo=mongodb&logoColor=white" alt="MongoDB 7"/>
<img src="https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker Compose"/>
<img src="https://img.shields.io/badge/Kubernetes-Helm-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white" alt="Kubernetes and Helm"/>
<img src="https://img.shields.io/badge/Tekton-Kaniko-FD495C?style=for-the-badge" alt="Tekton and Kaniko"/>
<img src="https://img.shields.io/badge/Terraform-AWS-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform and AWS"/>

</div>

---

## Overview

TaskList lets users create, complete, and delete tasks. The frontend serves the
web UI and proxies API requests; the backend stores tasks in MongoDB.

<p align="center">
  <img src="ui-preview.png" alt="TaskList web application preview" width="800"/>
</p>

| Component | Port | Role |
|---|---:|---|
| Frontend | 3000 | Web UI and `/api` proxy |
| Backend | 8080 | Task REST API |
| MongoDB | 27017 | Task storage |

## Technologies and delivery

- **Application:** Node.js 22, Express, MongoDB 7
- **Containers:** Docker and Docker Compose
- **Kubernetes:** Helm charts for frontend, backend, and MongoDB
- **CI/CD:** Tekton Pipeline with Kaniko image builds
- **Cloud:** Terraform provisions an AWS EC2 + Minikube environment

The Tekton pipeline clones the repository, builds and publishes the frontend
and backend images, then deploys the Helm releases. The configured image
version is `1.0.1`:

- `wrex1k/tasklist-frontend:1.0.1`
- `wrex1k/tasklist-backend:1.0.1`

## Run locally

Copy `.env.example` to `.env` and set MongoDB credentials and matching URL:

```dotenv
MONGO_USERNAME=root
MONGO_PASSWORD=local-dev-password
MONGO_URL=mongodb://root:local-dev-password@mongodb:27017/?authSource=admin
```

Start the application from the repository root:

```sh
docker compose up --build
```

Open [http://localhost:3000](http://localhost:3000). Stop the stack with
`docker compose down`.

## AWS deployment

The Terraform configuration describes a single `t3.medium` instance in
Frankfurt (`eu-central-1`), with a custom VPC, public subnet, Internet Gateway,
and route table. User data installs Docker, Minikube, `kubectl`, Helm, and Git,
then deploys the existing charts.

Minikube's Docker driver publishes NodePort `30080` to the EC2 host. SSH (`22`)
and the frontend (`30080`) are restricted to the configured public IPv4 `/32`.

See [terraform/README.md](terraform/README.md) for setup, deployment, and
cleanup instructions. Tekton manifests are documented in [tekton/README.md](tekton/README.md).
