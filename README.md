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
# Phase 1 – EC2 Setup & Kyra Application Deployment

## 1. Overview

In this phase, we prepared an existing AWS EC2 instance for the Kyra DevOps project and successfully deployed the frontend and backend using Docker Compose.

We also integrated AWS Systems Manager Parameter Store to manage application configuration and secrets securely, and configured MongoDB Atlas as the external database.

### Objectives

- Prepare an existing EC2 instance for application deployment.
- Configure EC2 IAM permissions.
- Enable AWS Systems Manager Session Manager.
- Store application configuration and secrets in Parameter Store.
- Configure MongoDB Atlas connectivity.
- Containerize and deploy frontend and backend services.
- Configure Nginx reverse proxy.
- Verify application connectivity and health.

---

## 2. Infrastructure Details

| Component | Configuration |
|---|---|
| Cloud Provider | AWS |
| Region | ap-south-1 (Mumbai) |
| EC2 Instance | m7i-flex.large |
| Operating System | Ubuntu 26.04.1 LTS |
| vCPUs | 2 |
| RAM | 8 GiB |
| Root EBS Volume | 30 GB |
| Container Runtime | Docker Engine |
| Container Orchestration | Docker Compose |
| Database | MongoDB Atlas |
| Configuration Management | AWS SSM Parameter Store |

### Existing EC2 Instance

Instead of creating another EC2 instance, we reused an existing instance to host the Kyra application and DevOps tools.

This allowed us to reuse existing infrastructure and avoid unnecessary instance provisioning.

---

## 3. IAM Role Configuration

Created and attached the following IAM role to EC2:

**Role:** `Kyra-EC2-Management-Role`

### Attached Policies

1. `AmazonSSMManagedInstanceCore`
   - Enables EC2 connectivity through AWS Systems Manager Session Manager.
   - Allows management without requiring SSH access.

2. `Kyra-ParameterStore-Read-Policy`
   - Allows the EC2 instance to retrieve application parameters.
   - Provides access to parameters under `/kyra/*`.

### Parameter Store Permissions

The custom policy grants:

- `ssm:GetParameter`
- `ssm:GetParameters`
- `ssm:GetParametersByPath`

The EC2 role has read-only Parameter Store access. Parameter creation and modification are performed through the AWS Console.

**Security principle:** Application instances should receive only the IAM permissions required for their responsibilities.

---

## 4. AWS Systems Manager Parameter Store Integration

Application configuration and sensitive values are stored centrally in AWS Systems Manager Parameter Store.

### Parameter Structure

All Kyra application parameters use the following naming convention:

`/kyra/prod/`

| Parameter | Type | Purpose |
|---|---|---|
| NODE_ENV | String | Application environment |
| PORT | String | Backend application port |
| MONGO_URI | SecureString | MongoDB Atlas connection URI |
| JWT_SECRET | SecureString | JWT signing secret |
| JWT_EXPIRE | String | JWT expiration configuration |
| CLOUDINARY_CLOUD_NAME | String | Cloudinary account configuration |
| CLOUDINARY_API_KEY | SecureString | Cloudinary API key |
| CLOUDINARY_API_SECRET | SecureString | Cloudinary API secret |
| CLIENT_URL | String | Frontend origin for CORS |

### How Parameter Store Integration Works

1. EC2 authenticates through its attached IAM role.
2. AWS CLI retrieves parameters from Parameter Store.
3. SecureString parameters are decrypted using authorized AWS permissions.
4. A temporary backend environment file is generated.
5. Docker Compose passes configuration to the backend container.
6. The deployment script removes the temporary environment file.

The backend continues using environment variables through `process.env`.

**Important:** Removing the host environment file does not remove environment variables from an already running container. Access to the Docker daemon must therefore be restricted.

---

## 5. MongoDB Atlas Integration

Instead of running MongoDB as another container on EC2, we configured MongoDB Atlas as the external database.

### Configuration

- MongoDB Atlas cluster created and configured separately.
- Connection URI stored as an AWS SSM SecureString parameter.
- EC2 public IP added to the Atlas Network Access IP Access List.

### Network Access

The EC2 public IP was added using a `/32` CIDR rule.

This allows the EC2 instance to connect to Atlas without opening database access to every public IP address.

**Why MongoDB Atlas?**

- Reduces local EC2 memory and disk consumption.
- Provides managed database infrastructure.
- Separates application compute from database management.
- Simplifies future migration to Kubernetes and EKS.

---

## 6. Docker Deployment Architecture

The application is deployed using Docker Compose.

### Application Components

| Service | Technology | Port |
|---|---|---|
| Frontend | React + Nginx | 8081 (host) → 80 (container) |
| Backend | Node.js + Express + Socket.IO | 5001 (internal) |
| Database | MongoDB Atlas | External |

### Request Flow

```text
                  Internet
                     |
                     |
               EC2 Public IP
                     |
                  Port 8081
                     |
                     v
              Frontend Container
                  (Nginx)
                     |
              Reverse Proxy
                     |
                     v
              Backend Container
               (Node.js:5001)
                     |
                     |
                     v
               MongoDB Atlas
```

### Nginx Reverse Proxy

Nginx serves the React frontend and forwards API requests to the backend container.

The frontend communicates with the backend through relative API paths.

This avoids hardcoding the EC2 public IP into the frontend application.

### Docker Compose Changes

The production Compose configuration includes:

- Frontend service.
- Backend service.
- Internal Docker network.
- Persistent uploads volume.

The local MongoDB service was removed because the application uses MongoDB Atlas.

---

## 7. Jenkins Port Conflict Resolution

The EC2 instance already had Jenkins running on port 8080.

When starting the Kyra frontend, Docker reported a port binding conflict:

`failed to bind host port 0.0.0.0:8080`

We identified the existing Java process as Jenkins.

Instead of stopping or modifying Jenkins, we changed the Kyra frontend host port.

### Final Port Configuration

| Service | Port |
|---|---:|
| Jenkins | 8080 |
| Kyra Frontend | 8081 |
| Kyra Backend | 5001 (internal) |

This allowed both applications to run on the same EC2 instance without conflicting host ports.

---

## 8. Deployment Automation

Created a deployment script:

`deploy.sh`

The script automates:

1. Retrieving application parameters from AWS SSM.
2. Decrypting authorized SecureString values.
3. Generating a temporary backend environment file.
4. Building Docker images.
5. Starting containers using Docker Compose.
6. Removing the temporary environment file through shell cleanup.

### Deployment Command

```bash
bash deploy.sh
```

### Docker Compose Validation

```bash
docker compose -f docker-compose.prod.yml config --services
```

```bash
docker compose -f docker-compose.prod.yml config --quiet
```

### Container Verification

```bash
docker ps
```

---

## 9. Application Validation

After deployment, we verified frontend and backend connectivity.

### Backend Health Check Through Nginx

```bash
curl -i http://localhost:8081/api/health
```

Expected response:

```json
{
  "status": "OK",
  "time": "..."
}
```

HTTP response:

`200 OK`

This confirmed that Nginx successfully forwarded the API request to the backend.

### Frontend Health Check

```bash
curl -I http://localhost:8081
```

Expected response:

`HTTP/1.1 200 OK`

### Container Status

```bash
docker ps
```

Both application containers were confirmed running:

- `kyra-frontend`
- `kyra-backend`

### Browser Access

The Kyra application was also tested through the EC2 public IP:

`http://52.66.186.16:8081`

---

## 10. Final Deployment Status

| Task | Status |
|---|---|
| Existing EC2 instance prepared | Completed |
| EC2 IAM role configured | Completed |
| Systems Manager Session Manager | Completed |
| AWS CLI installed | Completed |
| Parameter Store integration | Completed |
| MongoDB Atlas configured | Completed |
| Docker Compose updated | Completed |
| Frontend container deployed | Completed |
| Backend container deployed | Completed |
| Nginx reverse proxy verified | Completed |
| Backend health endpoint verified | Completed |
| Frontend HTTP response verified | Completed |
| Browser application access tested | Completed |

---

## 11. Important Security Considerations

- Never commit `.env` files or application secrets to GitHub.
- Use IAM roles instead of hardcoded AWS access keys.
- Store sensitive application configuration in SecureString parameters.
- Keep the EC2 IAM role restricted to required SSM read permissions.
- Restrict inbound EC2 security group rules to trusted source IPs wherever possible.
- Do not expose the backend port publicly unless required.
- Restrict access to the Docker daemon because it can expose container environment variables.
- MongoDB Atlas should allow only trusted application sources.

**Public IP consideration:** The current EC2 public IP is not an Elastic IP. If it changes after stopping and starting the instance, update the Atlas IP access list and the `CLIENT_URL` SSM parameter.

---

## 12. Outcome

Successfully deployed the Kyra MERN application on an existing AWS EC2 instance using Docker Compose.

Integrated AWS Systems Manager Parameter Store for centralized configuration and secrets management, configured MongoDB Atlas as the external database, and validated frontend-to-backend communication through Nginx.

The EC2 environment is now prepared for the next stage of the project: Jenkins-based CI/CD automation and integration of DevOps security and monitoring tools.

---

**Next Phase:** Jenkins CI/CD Pipeline Setup on EC2.
# Phase 2: Jenkins CI/CD Pipeline, Sonarqube & Trivy Setup

## 1. Overview

Configured a Jenkins-based CI/CD pipeline on an AWS EC2 instance to automate code quality analysis, Docker image builds, and container vulnerability scanning for the Kyra application.

Integrated SonarQube for static code analysis and Trivy for Docker image security scanning.

## 2. Infrastructure Details

| Component | Configuration |
|---|---|
| Cloud Provider | AWS |
| Compute | EC2 (`m7i-flex.large`) |
| Operating System | Ubuntu 26.04 LTS |
| Region | ap-south-1 |
| Access Management | AWS Systems Manager (SSM) |
| CI/CD Tool | Jenkins 2.580.3 |
| Java | OpenJDK 21 |
| Container Runtime | Docker |
| Code Quality | SonarQube Community |
| Security Scanner | Trivy 0.77.0 |

## 3. Jenkins Installation and Configuration

- Installed Jenkins directly on the EC2 instance using the official APT repository.
- Configured Jenkins as a systemd service.
- Accessed Jenkins through port `8080`.
- Installed and configured the required Jenkins plugins.
- Configured Git integration for source code management.
- Created a Jenkins Pipeline job named `Kyra-CI-CD`.
- Configured Pipeline Script from SCM using the GitHub repository.

**GitHub Repository:**  
https://github.com/KuldeepSahoo917/Kyra

**Branch:** `main`

**Pipeline Script:** `Jenkinsfile`

## 4. SonarQube Integration

Deployed SonarQube Community Edition using Docker Compose with PostgreSQL as its database.

### Configuration

- Deployed SonarQube on port `9000`.
- Configured PostgreSQL 16 for persistent database storage.
- Created a SonarQube project named `Kyra`.
- Generated a SonarQube authentication token.
- Stored the token securely in Jenkins Credentials.
- Configured SonarQube Server and SonarScanner under Jenkins System Configuration and Tools.
- Added `sonar-project.properties` to the project root.
- Configured a Jenkins webhook for Quality Gate integration.

### Pipeline Integration

Used the following Jenkins mechanisms:

- `withSonarQubeEnv()` to connect Jenkins with SonarQube.
- `waitForQualityGate()` to wait for the analysis result.
- `abortPipeline: true` to stop the pipeline if the Quality Gate fails.

## 5. Trivy Installation and Configuration

Installed Trivy on the EC2 host using the official Aqua Security APT repository.

### Configuration

- Installed Trivy 0.77.0.
- Downloaded and refreshed the vulnerability database.
- Verified Trivy execution using the Jenkins Linux user.
- Confirmed Jenkins had Docker group permissions.

### Manual Image Scanning

Scanned both Kyra Docker images:

```bash
trivy image --scanners vuln --severity HIGH,CRITICAL kyra-backend:latest

trivy image --scanners vuln --severity HIGH,CRITICAL kyra-frontend:latest
```

### Initial Vulnerability Results

| Docker Image | HIGH | CRITICAL | Total |
|---|---:|---:|---:|
| kyra-backend:latest | 5 | 4 | 9 |
| kyra-frontend:latest | 3 | 0 | 3 |
| **Total** | **8** | **4** | **12** |

These findings represent the initial security scan baseline. Application dependency remediation is outside the scope of this phase.

## 6. Docker Compose Configuration

Updated `docker-compose.prod.yml` with explicit Docker image tags.

Backend:

```yaml
backend:
  build:
    context: ./backend
    dockerfile: Dockerfile
  image: kyra-backend:latest
```

Frontend:

```yaml
frontend:
  build:
    context: ./frontend
    dockerfile: Dockerfile
  image: kyra-frontend:latest
```

Removed the obsolete backend `.env` file reference because production configuration is intended to come from AWS Systems Manager Parameter Store.

**Note:** Parameter Store retrieval and runtime injection must be configured in the deployment workflow. Removing `env_file` alone does not inject the parameters into containers.

## 7. Jenkins CI/CD Pipeline

The pipeline is defined in the root-level `Jenkinsfile`.

### Pipeline Stages

| Stage | Description |
|---|---|
| Checkout Verification | Verifies Jenkins pipeline execution. |
| Verify Project Structure | Checks repository and application directories. |
| SonarQube Code Analysis | Performs static code analysis. |
| Quality Gate | Checks the SonarQube Quality Gate result. |
| Build Docker Images | Builds backend and frontend images using Docker Compose. |
| Trivy Security Scan | Scans both images for HIGH and CRITICAL vulnerabilities. |

### Pipeline Execution Flow

```text
GitHub Repository
       |
       v
     Jenkins
       |
       v
Checkout Verification
       |
       v
Verify Project Structure
       |
       v
SonarQube Code Analysis
       |
       v
   Quality Gate
       |
       v
 Build Docker Images
       |
       v
 Trivy Security Scan
       |
       v
  Pipeline Complete
```

## 8. Jenkinsfile Highlights

Docker image build:

```groovy
stage('Build Docker Images') {
    steps {
        sh 'docker compose -f docker-compose.prod.yml build backend frontend'
    }
}
```

Trivy vulnerability scanning:

```groovy
stage('Trivy Security Scan') {
    steps {
        sh 'trivy image --scanners vuln --severity HIGH,CRITICAL kyra-backend:latest'
        sh 'trivy image --scanners vuln --severity HIGH,CRITICAL kyra-frontend:latest'
    }
}
```

The current configuration reports HIGH and CRITICAL vulnerabilities without automatically failing the pipeline solely because findings exist.

## 9. Git Contributions

Changes were committed separately to maintain a clear Git history.

| Commit | Description |
|---|---|
| `84e9f55` | Integrate Trivy security scanning into Jenkins pipeline |
| `aae3809` | Update production Docker Compose configuration |

Both commits were pushed successfully to the `main` branch.

## 10. Final Verification

Successfully executed the `Kyra-CI-CD` Jenkins pipeline.

Verified:

- Jenkins successfully retrieved the pipeline from GitHub.
- SonarQube code analysis executed successfully.
- Quality Gate passed.
- Docker images were built successfully.
- Trivy scanned the backend and frontend images.
- The complete Jenkins pipeline finished successfully.

## 11. Outcome

Established an automated CI pipeline integrating:

- Jenkins for pipeline orchestration.
- SonarQube for static code analysis.
- Docker for container image builds.
- Trivy for container vulnerability scanning.
- GitHub for source code management.

This phase establishes the CI and security-scanning foundation for the next infrastructure automation and deployment stages of the Kyra DevOps project.

---

**Project:** Kyra – DevOps CI/CD Implementation  
**Phase:** Jenkins CI/CD Pipeline Setup on AWS EC2  
**Status:** Completed
**Next Phase:** Terraform Setup.

# Kyra – Terraform Setup (AWS EKS Infrastructure)

## 1. Overview

This phase of the Kyra DevOps project focuses on provisioning cloud infrastructure on AWS using **Terraform (Infrastructure as Code)**.

Instead of manually creating AWS resources through the AWS Management Console, Terraform is used to define, provision, manage, and destroy the infrastructure.

The primary objective was to create a production-style Kubernetes environment using Amazon EKS, supported by a custom VPC, public and private subnets, networking components, IAM roles, and managed Kubernetes nodes.

### Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Create a custom VPC with public and private subnets across multiple Availability Zones.
- Deploy an Amazon EKS cluster.
- Configure managed Kubernetes worker nodes.
- Implement IAM roles and EKS access management.
- Configure Kubernetes networking add-ons.
- Store Terraform state remotely in Amazon S3.
- Implement remote state locking.
- Follow a modular and maintainable Terraform project structure.
- Support infrastructure destruction and recreation through Terraform.

---

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Amazon VPC | Network isolation |
| Amazon EC2 | Kubernetes worker nodes |
| Amazon EKS | Managed Kubernetes control plane |
| Amazon S3 | Remote Terraform state |
| AWS IAM | Identity and access management |
| NAT Gateway | Outbound internet connectivity for private subnets |
| Internet Gateway | Internet connectivity for public subnets |
| AWS CLI | AWS resource management |
| kubectl | Kubernetes cluster management |

### Versions and environment

- AWS Region: `ap-south-1` (Mumbai)
- AWS Account: `001800893431`
- Terraform: 1.17.3
- AWS Provider: 6.75.0
- EKS Kubernetes version: 1.37 (at the time of the deployment)
- EC2 operating system: Ubuntu 26.04.1 LTS
- Terraform execution environment: AWS EC2 instance

---

## 3. AWS Account and IAM Configuration

Terraform was configured to use a dedicated IAM execution role instead of using AWS root-user credentials.

### IAM roles

**1. Kyra-EC2-Management-Role**

This role is attached to the EC2 instance hosting the DevOps tools.

It provides the instance with AWS permissions for its management and automation activities.

**2. Kyra-Terraform-Execution-Role**

Terraform assumes this role through an AWS CLI profile named:

`kyra-terraform`

This separates Terraform infrastructure-management permissions from the EC2 instance's default IAM role.

### AWS identity verification

The following command was used to verify the identity assumed by Terraform:

```bash
aws sts get-caller-identity --profile kyra-terraform
```

Expected assumed-role identity:

```text
arn:aws:sts::001800893431:assumed-role/Kyra-Terraform-Execution-Role/KyraTerraformSession
```

### Important IAM lessons

During implementation, some permission errors were encountered.

Examples included:

- `eks:CreateAccessEntry`
- `iam:GetRole`
- `eks:DescribeUpdate`
- `ec2:DescribeVpcPeeringConnections`
- `elasticloadbalancing:DescribeLoadBalancers`

The missing permissions were identified through AWS error messages and addressed where required for provisioning.

**Best practice:** Grant only the permissions required for the Terraform operations being performed. Avoid unnecessarily broad IAM policies.

---

## 4. Terraform Remote Backend Configuration

Terraform normally stores its state locally in a `terraform.tfstate` file.

For this project, we configured an S3 remote backend so infrastructure state could be stored centrally in AWS.

### S3 backend details

| Configuration | Value |
|---|---|
| Backend | Amazon S3 |
| Bucket | `kyra-terraform-state-001800893431-ap-south-1` |
| State key | `kyra/eks/terraform.tfstate` |
| Region | `ap-south-1` |
| AWS profile | `kyra-terraform` |
| State locking | S3 native lock file |

### Why remote state?

Remote state provides:

- Centralized infrastructure state management.
- Persistence outside the EC2 instance.
- Easier recovery if the local environment is lost.
- A foundation for team-based Terraform workflows.
- Better coordination between Terraform operations.

### State locking

We enabled:

```hcl
use_lockfile = true
```

Terraform uses an S3 lock file to prevent simultaneous operations from modifying the same state.

This is important because running multiple Terraform operations against the same state can cause inconsistencies.

### Important distinction

The S3 backend is separate from the infrastructure managed by the Terraform configuration.

Destroying the EKS infrastructure does not automatically delete the S3 bucket containing the Terraform state.

We intentionally keep the backend separate so the state can be reused when rebuilding the infrastructure.

---

## 5. Terraform Project Structure

The Terraform configuration was organized into multiple files based on resource responsibilities.

```text
Kyra/
│
└── EKS_TERRAFORM/
    │
    ├── providers.tf
    ├── variables.tf
    ├── network.tf
    ├── cluster.tf
    ├── nodegroup.tf
    ├── access.tf
    ├── addons.tf
    ├── iam.tf
    ├── outputs.tf
    │
    ├── iam/
    │   └── IAM policy documents
    │
    ├── .terraform.lock.hcl
    └── README.md
```

Terraform also generates local working files and directories during initialization, such as `.terraform/` and saved plan files.

### File responsibilities

| File | Responsibility |
|---|---|
| `providers.tf` | AWS provider, region, profile and S3 backend configuration |
| `variables.tf` | Input variables used throughout Terraform |
| `network.tf` | VPC, subnets, route tables, Internet Gateway and NAT Gateway |
| `cluster.tf` | EKS cluster and control-plane configuration |
| `nodegroup.tf` | Managed Kubernetes worker node group |
| `access.tf` | EKS access entries and access-policy associations |
| `addons.tf` | EKS cluster add-ons |
| `iam.tf` | IAM roles and policy attachments |
| `outputs.tf` | Important infrastructure outputs |
| `iam/` | Supporting IAM policy documents |
| `.terraform.lock.hcl` | Provider dependency version and checksum information |

The configuration is separated into files to make infrastructure management easier and more maintainable.

---

## 6. VPC and Network Architecture

We created a custom VPC for the Kyra EKS environment.

### VPC configuration

| Configuration | Value |
|---|---|
| VPC name | `kyra-eks-vpc` |
| CIDR block | `10.0.0.0/16` |
| Region | `ap-south-1` |
| Availability Zones | `ap-south-1a`, `ap-south-1b` |
| Public subnets | 2 |
| Private subnets | 2 |

### Subnet configuration

| Subnet | Availability Zone | CIDR |
|---|---|---|
| Public Subnet 1 | ap-south-1a | `10.0.1.0/24` |
| Public Subnet 2 | ap-south-1b | `10.0.2.0/24` |
| Private Subnet 1 | ap-south-1a | `10.0.11.0/24` |
| Private Subnet 2 | ap-south-1b | `10.0.12.0/24` |

### Public subnets

Public subnets are used for resources that need direct internet-facing connectivity.

They are configured with:

- Internet Gateway connectivity.
- Public route table.
- Public IP assignment on instance launch.
- Kubernetes load-balancer discovery tags.

The public subnet tags include:

```text
kubernetes.io/role/elb = 1
```

These tags help the AWS Load Balancer Controller identify public subnets when provisioning internet-facing load balancers.

### Private subnets

Private subnets are used for internal infrastructure, especially Kubernetes worker nodes.

They are configured with:

- Private route table.
- Outbound internet connectivity through NAT Gateway.
- No direct inbound internet access through an Internet Gateway.
- Kubernetes internal load-balancer discovery tags.

The private subnet tags include:

```text
kubernetes.io/role/internal-elb = 1
```

### Internet Gateway

An Internet Gateway was created and attached to the VPC.

Its purpose is to provide internet connectivity to resources in public subnets through their route table.

### NAT Gateway

A NAT Gateway was configured in the public network.

It allows resources in private subnets to initiate outbound internet connections without exposing them directly to inbound internet traffic.

For example, Kubernetes worker nodes can download container images and access required external services.

An Elastic IP was allocated for the NAT Gateway.

**Cost consideration:** NAT Gateways have hourly and data-processing charges. They can become a significant expense in a learning environment.

### Network traffic flow

```text
                       Internet
                           |
                           |
                   Internet Gateway
                           |
                           |
                 Public Subnet Network
                           |
                    NAT Gateway
                           |
                  Private Subnet Network
                           |
                    EKS Worker Nodes
                           |
                      Kubernetes
```

---

## 7. Amazon EKS Cluster Setup

After creating the VPC and networking components, we provisioned an Amazon EKS cluster.

### EKS configuration

| Configuration | Value |
|---|---|
| Cluster name | `kyra-eks` |
| Region | `ap-south-1` |
| Kubernetes version | `1.37` |
| VPC | Kyra custom VPC |
| Networking | Public and private subnets |
| Cluster IAM role | `kyra-eks-cluster-role` |

Amazon EKS manages the Kubernetes control plane.

The control plane is responsible for:

- Kubernetes API operations.
- Scheduling workloads.
- Managing cluster state.
- Coordinating Kubernetes resources.
- Maintaining the Kubernetes control-plane components.

The control plane is managed by AWS rather than manually hosted on our EC2 instance.

### Why EKS?

EKS reduces the operational overhead of managing Kubernetes control-plane infrastructure.

We can focus on deploying and managing workloads while AWS manages the control plane.

---

## 8. IAM Roles for EKS

Two primary IAM roles were configured for the EKS infrastructure.

### EKS Cluster IAM Role

Role name:

`kyra-eks-cluster-role`

Purpose:

- Allows the EKS service to manage cluster-related AWS resources.
- Provides the required permissions for EKS control-plane operations.

### EKS Node IAM Role

Role name:

`kyra-eks-node-role`

Purpose:

- Allows Kubernetes worker nodes to communicate with AWS services.
- Provides permissions required by worker nodes.
- Supports ECR image retrieval and worker-node functionality.

### Policy attachments

The Terraform configuration included the following managed policies:

- `AmazonEKSClusterPolicy`
- `AmazonEKS_CNI_Policy`
- `AmazonEC2ContainerRegistryReadOnly`
- `AmazonEKSWorkerNodePolicy`

The policies are attached according to their respective role responsibilities.

---

## 9. EKS Managed Node Group

After provisioning the EKS cluster, we configured an EKS managed node group.

### Node group configuration

| Configuration | Value |
|---|---|
| Node group name | `kyra-eks-node-group` |
| Instance type | `t3.small` in the later configuration |
| Nodes | 3 in the later observed configuration |
| Subnets | Private subnets |
| IAM role | `kyra-eks-node-role` |
| Cluster | `kyra-eks` |

The initial configuration used `t3.medium` instances. We later changed to `t3.small` to reduce infrastructure costs.

We also increased the node count during the project.

### Why private worker nodes?

Worker nodes should not require direct public internet exposure.

Private placement provides:

- Reduced public attack surface.
- Internal communication with the cluster.
- Outbound internet access through NAT Gateway.
- A more production-oriented network design.

### Managed node group benefits

- AWS manages node-group provisioning.
- Simplified node replacement.
- Integration with EKS.
- Easier scaling and lifecycle management.

---

## 10. EKS Cluster Add-ons

We configured the following EKS add-ons:

### CoreDNS

CoreDNS provides DNS-based service discovery within Kubernetes.

It allows pods to resolve Kubernetes services and internal DNS records.

### kube-proxy

kube-proxy manages Kubernetes Service networking rules on worker nodes.

It helps route network traffic to the correct backend pods.

### VPC CNI

The Amazon VPC CNI plugin provides Kubernetes pod networking using AWS VPC networking.

It allows pods to receive IP addresses from the VPC network.

### Pod Identity Agent

The EKS Pod Identity Agent was also installed during the cluster setup work to support AWS Pod Identity integrations.

Note: The three add-ons above were explicitly present in the Terraform-managed add-on configuration. The Pod Identity Agent was installed separately.

---

## 11. EKS Access Management

We configured EKS access entries and access-policy associations.

### Terraform administrator access

The Terraform execution role was registered as an EKS access entry.

Its IAM identity was associated with the EKS cluster-admin access policy.

This enabled the Terraform execution identity to administer the cluster.

The configuration included:

- EKS access entry.
- EKS access-policy association.
- Cluster-admin permissions for the Terraform execution role.

This is an important part of EKS authentication and authorization.

### Configure kubectl

After creating the cluster, we configured local Kubernetes access using:

```bash
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name kyra-eks \
  --profile kyra-terraform
```

Verify cluster connectivity:

```bash
kubectl get nodes
```

Check system pods:

```bash
kubectl get pods -n kube-system
```

Check add-ons:

```bash
aws eks list-addons \
  --cluster-name kyra-eks \
  --region ap-south-1 \
  --profile kyra-terraform
```

---

## 12. Terraform Workflow

The infrastructure was managed using the standard Terraform workflow.

### Step 1: Initialize Terraform

```bash
cd ~/Kyra/EKS_TERRAFORM

terraform init
```

This initializes the Terraform working directory, configures the S3 backend, and downloads the required provider.

### Step 2: Format configuration files

```bash
terraform fmt -recursive
```

This formats Terraform configuration files consistently.

### Step 3: Validate configuration

```bash
terraform validate
```

This checks the Terraform configuration for syntax and structural errors.

### Step 4: Generate execution plan

```bash
terraform plan -out=tfplan
```

Terraform compares the desired infrastructure configuration with the existing infrastructure and generates an execution plan.

### Step 5: Review the plan

Before applying, inspect the proposed changes.

For example:

```bash
terraform show tfplan
```

The plan should be reviewed carefully before provisioning resources.

### Step 6: Apply infrastructure

```bash
terraform apply tfplan
```

Terraform provisions the resources defined in the execution plan.

### Step 7: Inspect managed resources

```bash
terraform state list
```

This displays the resources tracked in Terraform state.

### Step 8: Check outputs

```bash
terraform output
```

This displays the outputs defined in `outputs.tf`.

---

## 13. Terraform Outputs

The project exposed important infrastructure information through Terraform outputs.

The outputs included:

| Output | Description |
|---|---|
| `eks_cluster_name` | EKS cluster name |
| `eks_node_group_name` | Managed node group name |
| `public_subnet_ids` | Public subnet identifiers |
| `terraform_execution_identity` | Terraform assumed-role identity |
| `vpc_id` | VPC identifier |

Outputs make it easier to retrieve resource information without manually searching through the AWS Console.

---

## 14. Successful Infrastructure Provisioning

During the initial successful Terraform deployment, the execution completed with:

```text
Apply complete! Resources: 27 added, 0 changed, 0 destroyed.
```

The following resources were successfully provisioned:

- Custom VPC.
- Public and private subnets.
- Internet Gateway.
- NAT Gateway.
- Elastic IP.
- Route tables and associations.
- EKS cluster.
- EKS managed node group.
- IAM roles.
- IAM policy attachments.
- EKS access entry.
- EKS access-policy association.
- EKS add-ons.

The EKS cluster and managed node group both reported:

```text
ACTIVE
```

The Kubernetes nodes were subsequently verified through `kubectl`.

---

## 15. Issues Encountered and Resolutions

### Issue 1: Missing IAM permissions

**Problem:** Terraform encountered access-denied errors when creating EKS access entries and checking IAM roles.

**Resolution:** Identified the missing IAM permissions and updated the execution-role permissions where required.

**Learning:** Terraform needs permissions for both resource creation and supporting AWS API operations.

### Issue 2: EKS node group creation

**Problem:** The EKS cluster was created successfully, but the node group was initially missing from the cluster.

**Resolution:** Corrected the required IAM permissions and completed the managed node group provisioning.

**Learning:** EKS cluster creation and node group creation are separate operations.

### Issue 3: EKS node count and instance cost

**Problem:** The original node configuration used `t3.medium`.

**Resolution:** Changed the instance type to `t3.small` and later increased the node count.

**Learning:** Infrastructure sizing should balance application requirements and cloud costs.

### Issue 4: EKS access configuration

**Problem:** Kubernetes administration required an authorized IAM identity.

**Resolution:** Configured EKS access entries and associated the Terraform execution role with the cluster-admin access policy.

**Learning:** AWS IAM authentication and Kubernetes authorization must work together.

### Issue 5: Terraform state locking

**Problem:** After an interrupted Terraform operation, a subsequent plan failed with an S3 state-lock error.

**Resolution:** Checked for active Terraform processes before attempting to release the stale lock.

The original Terraform process eventually stopped, and the lock file was no longer present in S3.

**Learning:** Never force-unlock a Terraform state while another Terraform operation is still running.

### Issue 6: VPC destruction blocked by an ALB

**Problem:** During infrastructure cleanup, public subnets and VPC deletion remained pending.

Two network interfaces were identified as belonging to the Kubernetes-created Kyra Ingress Application Load Balancer.

**Resolution:** The Kyra ALB was deleted through the AWS Management Console. Its network interfaces were subsequently released.

**Learning:** Kubernetes-created AWS resources, such as load balancers, can outlive Terraform-managed EKS resources and prevent VPC deletion.

### Issue 7: IAM permission limitations during cleanup

**Problem:** The Terraform execution role did not have some diagnostic permissions, including:

- `elasticloadbalancing:DescribeLoadBalancers`
- `ec2:DescribeVpcPeeringConnections`

**Learning:** Read-only diagnostic operations also require IAM permissions.

---

## 16. Infrastructure Destruction

Terraform was also used to destroy the infrastructure when preparing for a fresh deployment.

### Generate a destroy plan

```bash
terraform plan -destroy -out=destroy.tfplan
```

This generates a plan describing the resources Terraform intends to remove.

### Review the destroy plan

```bash
terraform show destroy.tfplan
```

### Execute the destroy plan

```bash
terraform apply destroy.tfplan
```

### Verify Terraform state

```bash
terraform state list
```

The objective is to remove all Terraform-managed infrastructure resources while preserving the remote S3 backend.

### Important cleanup considerations

Terraform-managed resources are not necessarily the only resources created during an EKS deployment.

For example:

- Kubernetes Ingress can create AWS Application Load Balancers.
- Load balancers can create Elastic Network Interfaces.
- External controllers can provision AWS resources outside Terraform state.
- ECR repositories and images are separate from the EKS Terraform infrastructure.
- The EC2 instance hosting Jenkins and SonarQube is separate.
- The Terraform S3 backend must be preserved.

Before deleting a VPC, ensure that dependent resources such as load balancers, network interfaces, NAT Gateways, subnets, and other network attachments have been removed.

**Current cleanup note:** The last observed cleanup operation was still waiting for AWS to complete deletion of the VPC. Confirm the final Terraform process and state before starting a new infrastructure deployment.

---

## 17. Cost Management

The project was designed as a learning and portfolio project, so cost management was an important consideration.

The following resources can incur AWS charges:

| Resource | Cost consideration |
|---|---|
| EKS control plane | Cluster usage charges |
| EC2 worker nodes | Instance running time |
| NAT Gateway | Hourly and data-processing charges |
| Elastic IP | Applicable public IPv4 charges |
| Application Load Balancer | Hourly and usage charges |
| EBS volumes | Allocated storage |
| Data transfer | Applicable network transfer charges |

### Cost optimization measures

- Changed worker instance type from `t3.medium` to `t3.small`.
- Used Terraform to destroy infrastructure when not needed.
- Monitored resources created by Kubernetes controllers.
- Kept the Terraform state backend separate from the infrastructure lifecycle.

**Important:** Destroying EKS infrastructure does not automatically stop charges for unrelated EC2, ECR, S3, Jenkins, SonarQube, or other resources.

---

## 18. Security and Best Practices

The following practices were applied or considered during the implementation:

1. Avoid using the AWS root account for programmatic access.
2. Use IAM roles for AWS authentication.
3. Use a separate Terraform execution role.
4. Store Terraform state remotely in S3.
5. Enable state locking.
6. Keep worker nodes in private subnets.
7. Use IAM roles instead of hardcoded AWS credentials.
8. Review Terraform plans before applying changes.
9. Separate Terraform resources into logical configuration files.
10. Use appropriate Kubernetes access policies.
11. Avoid committing sensitive Terraform state or credentials to GitHub.
12. Monitor AWS resources to avoid unnecessary costs.

---

## 19. Important Terraform Commands Reference

| Command | Purpose |
|---|---|
| `terraform init` | Initialize Terraform |
| `terraform fmt -recursive` | Format Terraform files |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform plan -out=tfplan` | Save execution plan |
| `terraform show tfplan` | Inspect saved plan |
| `terraform apply` | Apply infrastructure changes |
| `terraform apply tfplan` | Apply a saved plan |
| `terraform output` | Display outputs |
| `terraform state list` | List tracked resources |
| `terraform state show RESOURCE` | Inspect a tracked resource |
| `terraform plan -destroy` | Preview destruction |
| `terraform apply destroy.tfplan` | Apply a saved destroy plan |
| `terraform force-unlock LOCK_ID` | Release a confirmed stale lock |

**Warning:** Never use `terraform force-unlock` until you have confirmed that the original Terraform operation is no longer running.

---

## 20. Final Outcome

The Terraform phase established the infrastructure foundation for the Kyra DevOps project.

The major achievements were:

- Infrastructure provisioning through Terraform.
- Remote state management using Amazon S3.
- State locking through S3.
- Custom multi-AZ VPC architecture.
- Public and private subnet configuration.
- Internet Gateway and NAT Gateway configuration.
- Amazon EKS cluster provisioning.
- Managed Kubernetes node group deployment.
- IAM roles and permissions configuration.
- EKS access management.
- Kubernetes add-on configuration.
- Terraform-based infrastructure lifecycle management.

This infrastructure provides the foundation for the next stages of the Kyra project:

1. Kubernetes application deployment.
2. AWS Load Balancer Controller and Ingress.
3. External Secrets Operator and AWS SSM integration.
4. Argo CD GitOps deployment.
5. Jenkins CI pipeline integration.
6. Automated container image deployment to Amazon EKS.

---

## Project Repository

**GitHub:** https://github.com/KuldeepSahoo917/Kyra

**Terraform directory:** `EKS_TERRAFORM/`

**AWS Region:** `ap-south-1`

**EKS Cluster:** `kyra-eks`

**Terraform Backend:** Amazon S3

---

*This document records the Terraform and EKS implementation performed during the Kyra DevOps project. Resource counts, instance types, and infrastructure status represent the configurations and results observed during the implementation; they should be checked against the latest Terraform configuration before a fresh deployment.*