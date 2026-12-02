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

## Application Repository

**GitHub:** https://github.com/KuldeepSahoo917/Kyra

---

**Project Status:** In Progress 🚧

**Focus:** End-to-End DevOps | AWS | Terraform | Jenkins | Docker | Kubernetes | GitOps