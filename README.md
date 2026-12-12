# Kyra – End-to-End DevOps Automation on AWS

An end-to-end DevOps implementation of **Kyra**, a SaaS Project Management Platform, using Jenkins, Terraform, Docker, Amazon ECR, Kubernetes (EKS), SonarQube, Trivy, and ArgoCD.

The project focuses on automating cloud infrastructure provisioning, application containerization, continuous integration, security scanning, and GitOps-based continuous deployment.

## Project Overview

Kyra is a project management platform built with React, Node.js, MongoDB, and Socket.IO.

This project implements a complete DevOps workflow to build, scan, containerize, and deploy the application on AWS EKS using Infrastructure as Code and GitOps practices.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| CI/CD | Jenkins |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Container Orchestration | Kubernetes, Amazon EKS |
| Code Quality | SonarQube |
| Security Scanning | Trivy |
| GitOps | ArgoCD |
| Version Control | Git, GitHub |
| Application | React, Node.js, MongoDB, Socket.IO |

## Architecture

```text
                 Developer
                     |
                     v
               GitHub Repository
                     |
                     v
              Jenkins Pipeline
                     |
              +------+------+
              |             |
              v             v
          SonarQube       Build
       Code Analysis       Docker
              |             |
              +------+------+
                     |
                     v
                Trivy Scan
                     |
                     v
                 Amazon ECR
                     |
                     v
           Update Kubernetes Manifests
                     |
                     v
             Manifest Repository
                     |
                     v
                  ArgoCD
                     |
                     v
               Amazon EKS
                     |
              +------+------+
              |             |
              v             v
          Frontend       Backend
              |             |
              +------+------+
                     |
                     v
                  MongoDB
                     |
                     v
              External Access
```

**Infrastructure Provisioning:**

```text
Jenkins
   |
   v
Terraform
   |
   v
AWS Infrastructure
   |
   +-- VPC
   +-- Subnets
   +-- IAM Roles
   +-- Security Groups
   +-- Amazon EKS
   +-- Amazon ECR
```

## Project Objectives

- Provision AWS infrastructure using reusable Terraform configurations.
- Automate infrastructure deployment through a parameterized Jenkins pipeline.
- Containerize frontend and backend application components using Docker.
- Store and manage Docker images in Amazon ECR.
- Integrate SonarQube for static code analysis.
- Integrate Trivy for container image vulnerability scanning.
- Deploy containerized applications on Amazon EKS.
- Implement GitOps-based deployment using ArgoCD.
- Automate Kubernetes deployments through Git-based manifest synchronization.

## Implementation Phases

### Phase 1 – Application Preparation
- Clone and understand the existing Kyra application.
- Configure frontend and backend services.
- Validate local application functionality.
- Prepare production Docker configurations.

### Phase 2 – AWS Infrastructure
- Configure AWS networking and IAM.
- Create VPC and subnet architecture.
- Configure security groups and access permissions.
- Prepare AWS infrastructure for EKS.

### Phase 3 – Terraform Automation
- Create reusable Terraform modules.
- Provision AWS infrastructure.
- Configure EKS and supporting resources.
- Integrate Terraform with Jenkins.

### Phase 4 – CI Pipeline with Jenkins
- Configure Jenkins and GitHub integration.
- Automate application checkout and build.
- Integrate SonarQube.
- Perform vulnerability scanning using Trivy.

### Phase 5 – Docker and Amazon ECR
- Build application Docker images.
- Tag images using unique build identifiers.
- Push images to Amazon ECR.

### Phase 6 – Kubernetes and Amazon EKS
- Configure Kubernetes deployments and services.
- Deploy frontend and backend workloads.
- Configure application networking.
- Expose the application for external access.

### Phase 7 – GitOps with ArgoCD
- Create a separate Kubernetes manifest repository.
- Configure ArgoCD to monitor the repository.
- Enable automated synchronization.
- Validate continuous deployment through Git changes.

### Phase 8 – Validation and Cleanup
- Validate the complete CI/CD workflow.
- Verify application availability.
- Test security scanning and GitOps synchronization.
- Destroy temporary AWS infrastructure using Terraform.

## Repository Structure

```text
Kyra/
│
├── frontend/
├── backend/
├── Dockerfile
├── docker-compose.yml
├── docker-compose.prod.yml
│
├── terraform/
│   ├── modules/
│   ├── environments/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── Jenkinsfile
│
├── k8s/
│   ├── frontend/
│   ├── backend/
│   └── argocd/
│
└── README.md
```

*The Terraform, Jenkins, and Kubernetes directories represent the planned project structure and will be added during implementation.*

## Expected Outcome

At completion, the project will demonstrate:

- Automated AWS infrastructure provisioning using Terraform.
- Parameterized CI/CD pipeline implementation using Jenkins.
- Code quality and container security checks.
- Docker image management using Amazon ECR.
- Container orchestration using Kubernetes on AWS EKS.
- GitOps-based continuous deployment using ArgoCD.
- End-to-end automation from source code changes to application deployment.

## Learning Outcomes

This project provides practical experience with:

- DevOps and CI/CD practices.
- AWS cloud infrastructure.
- Infrastructure as Code.
- Docker and Kubernetes.
- Container security.
- Jenkins pipeline automation.
- GitOps and ArgoCD.

# Kyra – End-to-End DevOps & Cloud Engineering Project

**Project Status:** In Progress  
**Cloud Provider:** Amazon Web Services (AWS)  
**Primary Region:** To be confirmed  
**Application:** React Frontend + Node.js Backend + MongoDB

## 1. Project Overview

Kyra is an end-to-end DevOps implementation project focused on building, automating, deploying, securing and monitoring a containerized application using modern DevOps and AWS technologies.

The objective is to implement a production-style DevOps workflow, starting with an existing EC2 management instance and progressing towards an AWS EKS-based Kubernetes deployment.

The project will cover Infrastructure as Code (IaC), CI/CD automation, containerization, security scanning, GitOps, secrets management and monitoring.

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Cloud | AWS |
| Version Control | Git, GitHub |
| Operating System | Linux |
| Containerization | Docker, Docker Compose |
| CI/CD | Jenkins |
| Infrastructure as Code | Terraform |
| Code Quality | SonarQube |
| Image Security | Trivy |
| Container Registry | Amazon ECR |
| Container Orchestration | Kubernetes, Amazon EKS |
| Configuration & Secrets | AWS Systems Manager Parameter Store |
| Kubernetes Deployment | Helm, kubectl |
| GitOps | ArgoCD |
| Monitoring | Prometheus, Grafana |

## 3. Project Architecture – Planned

The project will use two separate Jenkins pipelines.

### Pipeline 1 – Infrastructure Provisioning

Terraform will provision and manage AWS infrastructure.

Planned workflow:

1. Checkout Terraform configuration from GitHub.
2. Initialize Terraform.
3. Validate Terraform configuration.
4. Generate Terraform execution plan.
5. Review and approve infrastructure changes.
6. Apply Terraform configuration.
7. Provision AWS infrastructure.

Planned AWS resources:

- VPC and subnets
- Internet Gateway and NAT Gateway, where required
- Route Tables
- Security Groups
- IAM Roles and Policies
- Amazon EKS Cluster
- EKS Managed Node Group
- Supporting networking and infrastructure resources

The EKS Managed Node Group will manage worker-node capacity through its underlying Auto Scaling Group.

### Pipeline 2 – Application CI/CD

Jenkins will automate application build, security checks and delivery.

Planned workflow:

1. Checkout application source code from GitHub.
2. Run application tests.
3. Perform SonarQube code analysis.
4. Build frontend and backend Docker images.
5. Scan images using Trivy.
6. Push approved images to Amazon ECR.
7. Update Kubernetes deployment manifests.
8. Deploy through ArgoCD to Amazon EKS.
9. Verify application deployment and health.

### Monitoring

Prometheus and Grafana will be configured to monitor:

- Kubernetes cluster health
- Worker-node CPU and memory
- Pod status and restarts
- Application metrics
- Resource utilization

## 4. Work Completed So Far

### 4.1 Application Containerization – Local Environment

The Kyra application has been containerized using Docker.

Completed work includes:

- Frontend Dockerfile using a multi-stage build.
- Backend Dockerfile.
- Docker Compose production configuration.
- Nginx reverse proxy configuration.
- Frontend and backend container networking.
- MongoDB container with persistent storage.
- Application health endpoint verification.

The local Docker Compose deployment was successfully tested.

### 4.2 Jenkins Setup – Local Environment

Jenkins was configured using Docker.

Completed work includes:

- Jenkins LTS with JDK 21.
- Persistent Jenkins volume.
- Required Jenkins plugins.
- GitHub SCM integration.
- Pipeline job creation.
- Custom Jenkins Docker image with Docker CLI.
- Docker socket integration for local learning and image builds.

### 4.3 Initial CI Pipeline

A Jenkins pipeline was created and executed successfully.

The pipeline includes:

- GitHub source checkout.
- Project structure verification.
- Docker connectivity verification.
- Frontend Docker image build.
- Backend Docker image build.

Both application images were successfully built through Jenkins.

**Current pipeline status:** Initial CI pipeline validated locally. ECR push, security scanning and Kubernetes deployment are not yet implemented.

### 4.4 AWS EC2 Management Instance

An existing EC2 instance has been selected for the next stage of the project.

The instance will act as the DevOps management server for tools such as:

- Jenkins
- Docker
- SonarQube
- Trivy
- Terraform
- AWS CLI
- kubectl
- Helm

No additional EC2 instance has been created for this setup.

### 4.5 IAM Role Configuration

An IAM role was created and attached to the existing EC2 instance.

**IAM Role Name:** `Kyra-EC2-Management-Role`

**Attached AWS Managed Policy:**

`AmazonSSMManagedInstanceCore`

Purpose:

- Allows the EC2 instance to communicate with AWS Systems Manager.
- Enables Session Manager connectivity.
- Avoids depending on SSH keys for administrative access.

### 4.6 AWS Systems Manager Connectivity

The existing EC2 instance was started.

The instance appeared online in AWS Systems Manager.

**Verified status:** SSM Agent connectivity reported as Online.

Session Manager terminal access and Linux resource checks are still pending verification.

## 5. Current Implementation Status

| Component | Status |
|---|---|
| Kyra application Dockerization | Completed |
| Local Docker Compose deployment | Completed |
| Local Jenkins setup | Completed |
| Initial Jenkins CI pipeline | Completed |
| Docker image builds through Jenkins | Completed |
| Existing EC2 instance selected | Completed |
| EC2 IAM role created and attached | Completed |
| SSM Agent connectivity | Online |
| Session Manager terminal verification | Pending |
| EC2 CPU, RAM and disk assessment | Pending |
| SSM Parameter Store configuration | Pending |
| Docker setup on EC2 | Pending |
| Jenkins setup on EC2 | Pending |
| SonarQube integration | Pending |
| Trivy integration | Pending |
| Terraform infrastructure pipeline | Pending |
| AWS EKS provisioning | Pending |
| Amazon ECR integration | Pending |
| Kubernetes deployment | Pending |
| EKS Pod Identity and SSM integration | Pending |
| ArgoCD GitOps | Pending |
| Prometheus and Grafana | Pending |

## 6. Next Implementation Phases

### Phase 1 – EC2 Management Environment

- Verify Session Manager terminal access.
- Inspect Linux distribution and version.
- Check CPU, RAM and disk capacity.
- Configure least-privilege IAM permissions for Parameter Store.
- Create SSM parameters.
- Install and verify required DevOps tools.

### Phase 2 – Deploy Kyra on EC2

- Configure Docker Engine.
- Deploy frontend, backend and MongoDB.
- Retrieve application configuration securely from SSM.
- Verify networking, persistent storage and health checks.

### Phase 3 – Jenkins on EC2

- Configure Jenkins.
- Integrate GitHub.
- Configure Docker integration.
- Configure AWS permissions.
- Execute CI pipelines remotely.

### Phase 4 – Security and Code Quality

- Integrate SonarQube.
- Configure Trivy.
- Introduce security checks and quality gates.

### Phase 5 – Terraform and AWS Infrastructure

- Learn Terraform providers, resources, variables and state.
- Configure remote state in S3 with state locking.
- Write Terraform configurations for AWS networking and IAM.
- Provision EKS and managed node groups.
- Create an infrastructure Jenkins pipeline.

### Phase 6 – EKS and ECR

- Configure Amazon ECR.
- Connect EKS with worker nodes.
- Learn Kubernetes Deployments, Pods, Services and Ingress.
- Deploy Kyra frontend and backend.

### Phase 7 – Secrets Management

- Configure EKS Pod Identity.
- Associate a dedicated IAM role with the Kyra backend workload.
- Retrieve authorized SSM parameters through AWS SDK.
- Avoid storing secrets in GitHub and container images.

### Phase 8 – GitOps with ArgoCD

- Install ArgoCD on EKS.
- Configure Git repository integration.
- Synchronize Kubernetes manifests.
- Automate deployment reconciliation.

### Phase 9 – Monitoring and Observability

- Install Prometheus and Grafana.
- Monitor Pods, nodes and application metrics.
- Create monitoring dashboards.
- Configure alerts.

### Phase 10 – Final Validation and Cleanup

- Validate the complete CI/CD workflow.
- Document the architecture and implementation.
- Test application deployment and monitoring.
- Destroy AWS resources through Terraform when testing is complete.
- Verify that no unwanted billable resources remain.

## 7. Security Practices

The project will follow these security practices:

- Use IAM roles instead of hardcoded AWS access keys.
- Apply least-privilege IAM permissions.
- Store sensitive application configuration in SSM Parameter Store using SecureString.
- Avoid committing environment files and secrets to GitHub.
- Scan Docker images using Trivy.
- Use private subnets for internal application and worker-node resources where appropriate.
- Protect Terraform state and infrastructure operations.
- Separate management-instance permissions from EKS workload permissions.

## 8. Project Objective

The final objective is to demonstrate a complete DevOps lifecycle:

**Code → Build → Test → Scan → Push → Deploy → Monitor**

The project is being implemented incrementally, with each phase tested before proceeding to the next.

The focus is on understanding the purpose of each technology, its integration with other services, and how the same workflow is implemented in real-world production environments.

---

**Repository:** https://github.com/KuldeepSahoo917/Kyra

**Project Status:** In Progress – AWS EC2 and Systems Manager configuration underway.
