<div align="center">

# TaskList
### Cloud-native DevOps Project

A three-tier task management application packaged and deployed using a complete DevOps toolchain.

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

TaskList is a three-tier task management application that allows users to create, complete, and delete tasks.

The frontend provides the web interface and proxies API requests to the backend, which handles application logic and stores task data in MongoDB.

<img src="ui-preview.png" alt="TaskList web application preview" width="800"/>

### Application Components

| Component | Port | Responsibility |
|---|---:|---|
| Frontend | `3000` | Web UI and `/api` proxy |
| Backend | `8080` | Task REST API |
| MongoDB | `27017` | Persistent task storage |

## Architecture & Technologies

The project demonstrates a complete cloud-native application delivery workflow, combining containerization, orchestration, CI/CD automation, and Infrastructure as Code.

| Layer | Technology | Purpose |
|---|---|---|
| Application | Node.js 22, Express 4.21 | Frontend and backend services |
| Database | MongoDB 7 | Task persistence |
| Containerization | Docker, Docker Compose | Image builds and local environment |
| Orchestration | Kubernetes, Helm | Application deployment and management |
| CI/CD | Tekton, Kaniko | Automated builds and deployment |
| Infrastructure | Terraform, AWS EC2 | Cloud infrastructure provisioning |

### Repository Structure

```text
tasklist-devops/
├── backend/          # Backend REST API
├── frontend/         # Frontend web application
├── charts/           # Kubernetes Helm charts
│   ├── frontend/
│   ├── backend/
│   └── mongodb/
├── tekton/           # CI/CD pipeline manifests
├── terraform/        # AWS infrastructure
├── .env.example      # Environment configuration
├── docker-compose.yaml
└── README.md
```

## Local Development

The application can be started locally using Docker Compose, which runs the frontend, backend, and MongoDB services.

### Prerequisites

- Docker
- Docker Compose
- Git

### Configuration

Clone the repository:

```bash
git clone https://github.com/wrex1k/tasklist-devops.git
cd tasklist-devops
```

Create the environment file:

```bash
cp .env.example .env
```

Configure MongoDB credentials and connection URL:

```dotenv
MONGO_USERNAME=root
MONGO_PASSWORD=local-dev-password
MONGO_URL=mongodb://root:local-dev-password@mongodb:27017/?authSource=admin
```

### Start the application

```bash
docker compose up --build
```

Open the application at [http://localhost:3000](http://localhost:3000).

To stop the environment:

```bash
docker compose down
```

## Containerization

The frontend and backend are packaged as independent Docker images, allowing each service to be built and deployed separately.

**Published Docker images:**

| Service | Image |
|---|---|
| Frontend | `wrex1k/tasklist-frontend:1.0.1` |
| Backend | `wrex1k/tasklist-backend:1.0.1` |

MongoDB runs as a separate service.

This approach provides consistent runtime environments and simplifies application deployment across different environments.

## Kubernetes & Helm

Kubernetes is used to orchestrate the application containers, while Helm manages the deployment configurations.

The repository contains three Helm charts:

- **Frontend** – Web interface and external application access.
- **Backend** – REST API service.
- **MongoDB** – Database deployment and internal service.

Each component is deployed independently, allowing services to be managed and updated separately.

Useful commands for inspecting the cluster:

```bash
kubectl get pods
kubectl get deployments
kubectl get services
```

Helm releases can be inspected using:

```bash
helm list -A
```

## CI/CD – Tekton & Kaniko

Tekton automates the application build and deployment process using a Kubernetes-native CI/CD pipeline.

The pipeline performs the following stages:

1. **Git Clone** – Clones the application repository.
2. **Build Frontend** – Builds the frontend Docker image using Kaniko.
3. **Build Backend** – Builds the backend Docker image using Kaniko.
4. **Push Images** – Publishes both images to the configured container registry.
5. **Deploy with Helm** – Deploys or upgrades the application releases in Kubernetes.

The configured image version is `1.0.1`:

```text
wrex1k/tasklist-frontend:1.0.1
wrex1k/tasklist-backend:1.0.1
```

Kaniko builds container images directly inside Kubernetes without requiring a Docker daemon.

For pipeline configuration and execution instructions, see [tekton/README.md](tekton/README.md).

## AWS Infrastructure – Terraform

Terraform provisions the cloud infrastructure required to run the application on AWS.

### Infrastructure Overview

The configuration describes a single EC2 instance in Frankfurt (`eu-central-1`).

| Resource | Configuration |
|---|---|
| EC2 Instance | `t3.medium` |
| AWS Region | `eu-central-1` |
| Networking | Custom VPC |
| Subnet | Public subnet |
| Internet Access | Internet Gateway |
| Routing | Route Table |
| Kubernetes | Minikube |

### Automated Provisioning

EC2 user data automates the initial server configuration and installs:

- Docker
- Minikube
- kubectl
- Helm
- Git

After installation, Minikube is initialized using the Docker driver and the application is deployed using the existing Helm charts.

### Application Access

Minikube exposes the frontend through NodePort `30080`, published on the EC2 host.

```text
http://EC2_PUBLIC_IP:30080
```

Network access is restricted:

| Port | Purpose |
|---|---|
| `22` | SSH access |
| `30080` | TaskList frontend |

Both ports are limited to the configured public IPv4 `/32` address.

For complete infrastructure setup, deployment, and cleanup instructions, see [terraform/README.md](terraform/README.md).

## Security Considerations

The project includes basic security configurations:

- Restricted SSH and frontend access using IP-based security group rules.
- Environment variables for MongoDB credentials.
- Separation of application services.
- Dedicated Kubernetes deployments and services.

For production environments, additional measures such as HTTPS, Kubernetes Secrets, persistent database backups, IAM roles, and container image scanning should be considered.

## Cleanup

Stop the local Docker Compose environment:

```bash
docker compose down
```

Remove Kubernetes Helm releases:

```bash
helm uninstall frontend
helm uninstall backend
helm uninstall mongodb
```

Destroy the AWS infrastructure provisioned by Terraform:

```bash
cd terraform
terraform destroy
```

---

<div align="center">

**Cloud-native DevOps Project**

*Docker · Kubernetes · Tekton · Terraform · AWS*

</div>
