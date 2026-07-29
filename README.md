# 🚀 Kubernetes Infrastructure as Code with Terraform

![Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?logo=terraform&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-336791?logo=postgresql&logoColor=white)
![Django](https://img.shields.io/badge/Django-REST%20API-092E20?logo=django&logoColor=white)
![React](https://img.shields.io/badge/React-Frontend-61DAFB?logo=react&logoColor=black)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white)
![NGINX Ingress](https://img.shields.io/badge/NGINX-Ingress-009639?logo=nginx&logoColor=white)

## Description

This project demonstrates how to provision a complete Kubernetes application using the Terraform Kubernetes Provider following Infrastructure as Code best practices. The infrastructure is organized into reusable modules and deploys a production-like environment including PostgreSQL, Django REST Framework, React, ConfigMaps, Secrets, StatefulSets, Deployments, Services and Ingress.

## 🗺️ Architecture

```
                    Terraform
                            │
            ┌───────────────┼────────────────┐
            │               │                │
            ▼               ▼                ▼
    Namespace        ConfigMap         Secrets
            │
            ├───────────────────────────────────────────────┐
            │                                               │
            ▼                                               ▼
    StatefulSet (PostgreSQL)                     Deployment (Backend)
            │                                               │
    Headless Service                            ClusterIP Service
                                                        │
                                                        ▼
                                            Deployment (Frontend)
                                                        │
                                                ClusterIP Service
                                                        │
                                                        ▼
                                                NGINX Ingress
                                                tasks-app.local
                                                api-tasks.local
```

## Project Structure

![Project Structure](./assets/project_structure.png)

## Modules

```
| Module          | Responsibility                                     |
| --------------- | -------------------------------------------------- |
| namespace       | Creates the Kubernetes namespace                   |
| postgres        | Deploys PostgreSQL StatefulSet                     |
| backend         | Deploys Django API                                 |
| frontend        | Deploys React application                          |
| configuration   | Creates ConfigMaps                                 |
| secrets         | Creates application Secrets                        |
| service_account | Creates ServiceAccount and registry authentication |
| ingress         | Exposes frontend and backend                       |


```

## Technologies

- Terraform
- Kubernetes Provider
- Kubernetes
- PostgreSQL
- Django REST Framework
- React + Vite + TailwindCSS
- NGINX Ingress
- Docker Registry

## Infrastructure Decisions

Why StatefulSet instead of Deployment?

```
Databases are stateful, that is, they change their state, so it is recommended to use statefulset instead of deployment
```

Why ConfigMap and Secret are separated?

```
They are used separately because secrets handle sensitive information that should not be exposed and configMaps mainly handle environment variables and ports
```

Why volumeClaimTemplates?

```
Choose volumesClaimTemplates, to automate the creation of unique PVCs for each replica in a StatefulSet, avoiding manual management and ensuring that each Pod retains its own exclusive storage when scaling or rebooting. Thus guaranteeing automatic scaling, data isolation and identity persistence
```

Why a Headless Service?

```
A statefulSet needs a stable identity for each Pod, so Headless Service (clusterIP = None) allows precisely that DNS resolution.

```

Why reusable Terraform modules?

```
Reusable Terraform modules act like functions in standard programming languages, allowing you to package multiple infrastructure resources into a single, repeatable block. Instead of copying and pasting complex code blocks across different environments (such as development, staging, and production), you write the infrastructure template once and dynamically change its behavior using input variables

```

## Features

- Modular Infrastructure as Code
- Kubernetes Provider
- Namespace isolation
- ConfigMap management
- Secret management
- Private Docker Registry authentication
- PostgreSQL StatefulSet
- Persistent Storage
- Headless Service
- NGINX Ingress
- Environment variables management

## Prerequisites

- Kubernetes Cluster
- Terraform
- NGINX Ingress Controller
- Docker Registry

## Deployment

```bash
terraform init
terraform plan
terraform apply
```

## License
```
MIT License
```


## Screenshots Infraestructure
- terraform plan
![Terraform plan](./assets/terraform_plan.png)

- terraform apply
![Terraform apply](./assets/terraform_apply.png)

- terraform apply complete
![Terraform apply + more](./assets/terraform_apply_1.png)

- kubectl get pods
![Pods](./assets/get_pods.png)

- kubectl get ingress
![Ingress](./assets/ingress.png)

- kubectl get pvc
![PVC](./assets/pvc.png)

## Screenshots App

- Client-Task-Form
![Client-1](./assets/app-1.png)

- Client-Task-Created
![Client-1](./assets/app-2.png)

- Backend-Swagger
![backend-1](./assets/backend-1.png)

- Backend-DRF
![backend-2](./assets/backend-2.png)

## Future Improvements

- Helm Provider
- External Secrets
- Cert-Manager
- GitHub Actions
- GitLab CI/CD
- Monitoring with Prometheus and Grafana
- OpenTelemetry
- Horizontal Pod Autoscaler