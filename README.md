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

# Kyra – Kubernetes Setup & GitOps Deployment

## 1. Overview

This phase focuses on deploying and managing the Kyra application on Amazon Elastic Kubernetes Service (EKS).

After provisioning the AWS infrastructure using Terraform, we configured Kubernetes, installed the required controllers, deployed the application, and integrated Argo CD for GitOps-based deployment management.

The objective was to establish a production-style Kubernetes environment where application deployments are managed through Kubernetes manifests stored in GitHub.

### Objectives

- Connect to the Amazon EKS cluster using kubectl.
- Configure Kubernetes namespaces and resources.
- Install AWS Load Balancer Controller.
- Configure application Ingress using an AWS Application Load Balancer.
- Install External Secrets Operator.
- Integrate AWS Systems Manager Parameter Store.
- Deploy frontend and backend workloads.
- Configure Kubernetes Services and ConfigMaps.
- Install Argo CD for GitOps.
- Connect Argo CD with the GitHub repository.
- Manage application synchronization through Git.

---

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Amazon EKS | Managed Kubernetes cluster |
| Kubernetes | Container orchestration |
| kubectl | Kubernetes CLI |
| AWS Load Balancer Controller | AWS load balancer provisioning |
| Application Load Balancer | External application access |
| External Secrets Operator | Synchronize external secrets into Kubernetes |
| AWS SSM Parameter Store | Secure application configuration |
| Argo CD | GitOps continuous delivery |
| GitHub | Source control and Kubernetes manifests |
| Docker | Container images |

---

## 3. Kubernetes Cluster Access

After creating the EKS cluster through Terraform, we configured kubectl to communicate with the cluster.

### Update kubeconfig

```bash
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name kyra-eks \
  --profile kyra-terraform
```

This command updates the local kubeconfig file with the EKS cluster connection details.

### Verify cluster connectivity

```bash
kubectl get nodes
```

Check cluster information:

```bash
kubectl cluster-info
```

Check system pods:

```bash
kubectl get pods -n kube-system
```

The worker nodes were successfully registered and reached the Ready state.

---

## 4. Kubernetes Namespace

We created a dedicated namespace for the Kyra application.

Namespace:

`kyra`

A separate namespace helps logically isolate application resources from Kubernetes system components and other workloads.

Check namespaces:

```bash
kubectl get namespaces
```

Check Kyra resources:

```bash
kubectl get all -n kyra
```

---

## 5. AWS Load Balancer Controller

We installed the AWS Load Balancer Controller in the EKS cluster.

The controller manages AWS Elastic Load Balancing resources based on Kubernetes Ingress and Service configurations.

### Purpose

- Automatically provision AWS Application Load Balancers.
- Configure load balancer listeners and target groups.
- Integrate Kubernetes Ingress with AWS networking.
- Support internet-facing and internal load balancers.
- Manage load balancer resources through Kubernetes manifests.

### Installation details

- Controller: AWS Load Balancer Controller
- Version used: `v3.8.0`
- Cluster: `kyra-eks`
- VPC: Kyra custom VPC
- Region: `ap-south-1`

During installation, we encountered a VPC discovery issue.

We resolved it by explicitly configuring the controller with the VPC ID:

```text
--aws-vpc-id=vpc-08cb46bb6ef263d53
```

This helped the controller identify the correct VPC.

### Verify controller

```bash
kubectl get deployment -n kube-system
```

Check controller pods:

```bash
kubectl get pods -n kube-system | grep aws-load-balancer-controller
```

---

## 6. Kubernetes Application Ingress

We configured an Ingress resource to expose the Kyra application externally.

The AWS Load Balancer Controller observed the Ingress configuration and provisioned an AWS Application Load Balancer.

### Architecture

```text
                  Internet
                     |
                     |
              Application ALB
                     |
                  Ingress
                     |
              Kubernetes Services
                 /       \
                /         \
           Frontend      Backend
              |              |
          Frontend Pods   Backend Pods
```

### Ingress responsibilities

- Provide external application access.
- Route incoming traffic to Kubernetes Services.
- Integrate with AWS Application Load Balancer.
- Provide a centralized entry point for application traffic.

The ALB was successfully provisioned through the AWS Load Balancer Controller.

The generated ALB DNS was used to access the Kyra application.

**Important:** The original ALB DNS belongs to the previous EKS deployment. A new ALB will receive a different DNS name after infrastructure recreation.

---

## 7. External Secrets Operator

We installed External Secrets Operator (ESO) to integrate Kubernetes with AWS Systems Manager Parameter Store.

Instead of storing application credentials directly inside Kubernetes manifests, ESO retrieves secret values from an external secret-management system.

### Why External Secrets Operator?

- Avoid hardcoding sensitive credentials in GitHub.
- Retrieve secrets from external secret stores.
- Synchronize external values into Kubernetes Secrets.
- Separate application configuration from deployment manifests.
- Simplify secret rotation and management.

### Secret management architecture

```text
          AWS SSM Parameter Store
                    |
                    |
          External Secrets Operator
                    |
                    |
             SecretStore
                    |
                    |
             ExternalSecret
                    |
                    |
          Kubernetes Secret
                    |
                    |
             Backend Pods
```

### AWS SSM Parameter Store

We used the following parameter path:

```text
/kyra/prod/
```

The application configuration included:

- `NODE_ENV`
- `PORT`
- `MONGO_URI`
- `JWT_SECRET`
- `JWT_EXPIRE`
- Cloudinary configuration
- `CLIENT_URL`

These values were maintained in AWS SSM Parameter Store.

### SecretStore

We configured a Kubernetes SecretStore named:

`kyra-ssm-store`

It defines the connection between External Secrets Operator and AWS Systems Manager Parameter Store.

### ExternalSecret

We created an ExternalSecret named:

`kyra-backend-secrets`

It retrieves the required application secrets from AWS SSM and synchronizes them into a Kubernetes Secret.

### Verification

Check SecretStore:

```bash
kubectl get secretstore -n kyra
```

Check ExternalSecret:

```bash
kubectl get externalsecret -n kyra
```

Describe ExternalSecret:

```bash
kubectl describe externalsecret kyra-backend-secrets -n kyra
```

The ExternalSecret successfully synchronized the configured secret values.

---

## 8. Kyra Kubernetes Application Deployment

We deployed the Kyra application using Kubernetes manifests maintained in the GitHub repository.

The application consists of:

- React frontend.
- Node.js and Express backend.
- Socket.IO communication.
- MongoDB database integration.

### Application architecture

```text
                 Internet
                    |
                    |
              AWS Application ALB
                    |
                 Ingress
                    |
             Kubernetes Services
                /         \
               /           \
          Frontend        Backend
          Service         Service
             |               |
         Frontend Pods    Backend Pods
                             |
                             |
                        MongoDB
```

### Frontend Deployment

The frontend runs as a Kubernetes Deployment.

Responsibilities:

- Serve the React application.
- Handle user-facing requests.
- Communicate with the backend API.
- Provide the application interface.

### Backend Deployment

The backend runs as a Kubernetes Deployment.

Responsibilities:

- Handle application APIs.
- Manage authentication.
- Handle Socket.IO communication.
- Connect to MongoDB.
- Read application secrets from Kubernetes.

### Replica configuration

The previously deployed frontend and backend each used two replicas.

This provides multiple application instances for availability and workload distribution.

Verify deployments:

```bash
kubectl get deployments -n kyra
```

Verify pods:

```bash
kubectl get pods -n kyra
```

Verify services:

```bash
kubectl get services -n kyra
```

---

## 9. Kubernetes ConfigMap

We configured a ConfigMap to store non-sensitive application configuration.

ConfigMap:

`kyra-config`

One important configuration was:

`CLIENT_URL`

It was configured with the generated application ALB DNS.

The frontend/backend application configuration can therefore be updated without hardcoding environment-specific values into the application image.

### Important distinction

| ConfigMap | Kubernetes Secret |
|---|---|
| Stores non-sensitive configuration | Stores sensitive configuration |
| Example: application URL | Example: JWT secret |
| Managed through ConfigMap manifests | Synchronized through External Secrets Operator |

The ALB DNS value must be updated after a fresh deployment because the new ALB receives a different DNS name.

---

## 10. Argo CD Installation

We installed Argo CD inside the EKS cluster.

Argo CD is a GitOps continuous delivery tool for Kubernetes.

It continuously monitors the desired application configuration stored in Git and compares it with the actual Kubernetes cluster state.

### Installation details

| Configuration | Value |
|---|---|
| Tool | Argo CD |
| Version | `v3.6.7` |
| Namespace | `argocd` |
| Cluster | `kyra-eks` |
| Application repository | GitHub |
| Repository branch | `main` |

### Why Argo CD?

Without GitOps, Kubernetes resources may be deployed manually using kubectl.

With Argo CD:

- Git becomes the source of truth.
- Kubernetes manifests are stored in GitHub.
- Argo CD monitors repository changes.
- Application synchronization can be managed centrally.
- Configuration drift can be identified.
- Rollback and deployment history become easier to manage.

### Argo CD architecture

```text
                GitHub Repository
                        |
                        |
                   Git Changes
                        |
                        |
                     Argo CD
                        |
                        |
                 Desired State
                        |
                        |
                Kubernetes Cluster
                        |
                        |
                Kyra Application
```

### Argo CD installation location

Argo CD was installed inside Kubernetes, in the `argocd` namespace.

It runs as Kubernetes workloads, including:

- Application Controller.
- Applicationset Controller.
- API Server.
- Repository Server.
- Redis.
- Notifications Controller.
- Dex Server.

Verify Argo CD:

```bash
kubectl get pods -n argocd
```

Check services:

```bash
kubectl get services -n argocd
```

---

## 11. Argo CD UI Access

We accessed the Argo CD UI using Kubernetes port forwarding.

Command:

```bash
kubectl port-forward svc/argocd-server \
  -n argocd 8082:443 \
  --address 0.0.0.0
```

The UI was accessed using:

```text
https://<EC2-PUBLIC-IP>:8082
```

Port `8082` was selected because Jenkins was already using port `8080`.

The port-forward process must remain running while accessing the UI through this method.

---

## 12. Argo CD Application Configuration

We created an Argo CD application named:

`kyra`

### Application configuration

| Configuration | Value |
|---|---|
| Application name | `kyra` |
| Project | `default` |
| Repository | `https://github.com/KuldeepSahoo917/Kyra.git` |
| Branch | `main` |
| Manifest path | `K8S` |
| Destination cluster | `https://kubernetes.default.svc` |
| Destination namespace | `kyra` |
| Sync policy | Manual |

### Repository structure

The Kubernetes manifests are maintained in:

```text
Kyra/
│
└── K8S/
    ├── backend.yaml
    ├── frontend.yaml
    ├── configmap.yaml
    ├── ingress.yaml
    ├── secretstore.yaml
    └── external-secret.yaml
```

Argo CD monitors the `K8S` directory for the desired application state.

### Manual synchronization

We initially configured the application with manual synchronization.

This means Argo CD detects differences between Git and the Kubernetes cluster, but deployment changes require an explicit synchronization action.

---

## 13. Argo CD Application Health and Sync Status

Argo CD provides two important application status indicators.

### Sync Status

Sync status indicates whether the live Kubernetes resources match the desired configuration in Git.

Possible states include:

- Synced
- OutOfSync
- Unknown

### Health Status

Health status indicates the operational health of Kubernetes resources.

Possible states include:

- Healthy
- Progressing
- Degraded
- Suspended
- Missing
- Unknown

During implementation, the Kyra application reached Healthy status but was initially OutOfSync because the ConfigMap contained a different CLIENT_URL value.

We corrected the GitHub manifest to match the intended application configuration.

This demonstrated how Argo CD detects configuration drift.

---

## 14. GitOps Workflow

The Kyra deployment follows a GitOps-oriented workflow.

```text
              Developer
                  |
                  |
             Code Changes
                  |
                  |
             GitHub Repo
                  |
                  |
               Argo CD
                  |
                  |
          Kubernetes Manifests
                  |
                  |
            EKS Kubernetes
                  |
                  |
             Kyra Pods
```

### Workflow

1. Application and Kubernetes configuration are maintained in GitHub.
2. Changes are committed and pushed to the repository.
3. Argo CD monitors the configured repository and path.
4. Argo CD detects differences between Git and the live cluster.
5. The application is synchronized when approved.
6. Kubernetes applies the desired configuration.
7. Argo CD reports application health and synchronization status.

---

## 15. Troubleshooting and Issues Resolved

### Issue 1: AWS Load Balancer Controller VPC discovery

**Problem:** The controller could not correctly identify the VPC.

**Resolution:** Explicitly configured the controller with the VPC ID.

**Learning:** AWS controllers require correct network discovery and IAM configuration.

### Issue 2: External Secrets synchronization

**Problem:** Kubernetes needed access to secrets stored in AWS SSM.

**Resolution:** Configured the SecretStore and ExternalSecret integration.

**Learning:** External Secrets Operator separates secret storage from Kubernetes deployment configuration.

### Issue 3: Argo CD pod initialization

**Problem:** Some Argo CD pods initially remained Pending during installation.

**Resolution:** Investigated Kubernetes pod status and resource availability. The Argo CD components eventually reached Running and Ready states.

**Learning:** Kubernetes controllers and pods depend on available cluster resources and correctly configured dependencies.

### Issue 4: Argo CD server secret key

**Problem:** The Argo CD server encountered an issue involving `server.secretkey`.

**Resolution:** Investigated and corrected the required Argo CD secret configuration.

**Learning:** Argo CD components depend on their required Kubernetes Secrets and configuration.

### Issue 5: Argo CD OutOfSync status

**Problem:** The application was Healthy but OutOfSync.

**Resolution:** Corrected the ConfigMap value in Git to match the intended live configuration.

**Learning:** A healthy application can still be OutOfSync if its live configuration differs from Git.

### Issue 6: Port conflict

**Problem:** Port `8080` was already occupied by Jenkins.

**Resolution:** Used port `8082` for Argo CD port forwarding.

**Learning:** Different services running on the same host must use distinct host ports.

---

## 16. Verification Commands

### Cluster verification

```bash
kubectl get nodes
kubectl get namespaces
kubectl cluster-info
```

### Kyra application verification

```bash
kubectl get all -n kyra
kubectl get pods -n kyra
kubectl get ingress -n kyra
kubectl get configmap -n kyra
```

### External Secrets verification

```bash
kubectl get secretstore -n kyra
kubectl get externalsecret -n kyra
```

### Argo CD verification

```bash
kubectl get pods -n argocd
kubectl get services -n argocd
```

### Controller verification

```bash
kubectl get pods -n kube-system
```

---

## 17. Security Best Practices

The following security practices were implemented or considered:

1. Store application secrets in AWS SSM Parameter Store.
2. Avoid committing sensitive values to GitHub.
3. Use External Secrets Operator to synchronize external secrets.
4. Use IAM roles for AWS service access.
5. Keep Kubernetes worker nodes in private subnets.
6. Use Kubernetes namespaces for resource isolation.
7. Keep application configuration separate from container images.
8. Use Git as the desired-state source for Kubernetes resources.
9. Review application configuration changes before synchronization.
10. Avoid exposing internal Kubernetes services unnecessarily.

---

## 18. Final Outcome

The Kubernetes and GitOps phase established the application deployment environment for Kyra.

Major achievements:

- Connected to Amazon EKS using kubectl.
- Configured the Kyra application namespace.
- Installed AWS Load Balancer Controller.
- Provisioned an AWS Application Load Balancer through Kubernetes Ingress.
- Installed External Secrets Operator.
- Integrated AWS SSM Parameter Store.
- Deployed frontend and backend workloads.
- Configured Kubernetes Services and ConfigMaps.
- Installed Argo CD inside EKS.
- Connected Argo CD to GitHub.
- Created the Kyra Argo CD application.
- Verified application health and synchronization behavior.
- Established a GitOps-based deployment workflow.

---

## 19. Next Phase

The next phase focuses on **CI/CD Pipeline Automation using Jenkins**.

Planned workflow:

1. Developer pushes code to GitHub.
2. Jenkins detects repository changes.
3. Jenkins checks out the application source code.
4. SonarQube performs static code analysis.
5. Quality Gate validates code quality.
6. Docker builds frontend and backend images.
7. Trivy scans container images for vulnerabilities.
8. Jenkins pushes approved images to Amazon ECR.
9. Jenkins updates Kubernetes image tags in GitHub.
10. Argo CD detects the manifest changes.
11. Argo CD synchronizes the updated application to EKS.

### CI/CD architecture

```text
                 Developer
                     |
                     |
                   GitHub
                     |
                     |
                   Jenkins
                     |
          -------------------------
          |           |           |
       SonarQube    Docker      Trivy
          |         Build        |
          |           |           |
          -------------------------
                     |
                     |
                Amazon ECR
                     |
                     |
              Update K8S Manifests
                     |
                     |
                   GitHub
                     |
                     |
                  Argo CD
                     |
                     |
                 Amazon EKS
                     |
                     |
                Kyra Application
```

---

## Project Repository

**GitHub:** https://github.com/KuldeepSahoo917/Kyra

**Kubernetes manifests:** `K8S/`

**AWS Region:** `ap-south-1`

**EKS Cluster:** `kyra-eks`

**GitOps Tool:** Argo CD

**Secrets Management:** External Secrets Operator + AWS SSM Parameter Store

---

*This README documents the Kubernetes and GitOps implementation performed during the Kyra DevOps project. The previous EKS environment was subsequently selected for Terraform destruction and recreation. The recorded ALB DNS, VPC ID, and cluster resources refer to that earlier deployment and must be refreshed after rebuilding the infrastructure.*

## 20. Detailed Kubernetes Architecture

The Kyra application uses a multi-tier Kubernetes architecture deployed on Amazon EKS.

### Component responsibilities

| Component | Responsibility |
|---|---|
| AWS ALB | External HTTP/HTTPS traffic entry point |
| AWS Load Balancer Controller | Provisions and manages AWS load balancers |
| Kubernetes Ingress | Defines external routing rules |
| Frontend Service | Routes traffic to frontend pods |
| Backend Service | Routes API traffic to backend pods |
| Frontend Deployment | Manages frontend replicas |
| Backend Deployment | Manages backend replicas |
| External Secrets Operator | Retrieves external application secrets |
| ConfigMap | Stores non-sensitive configuration |
| Argo CD | Maintains GitOps deployment synchronization |

### Request flow

1. A user accesses the Kyra application through the ALB DNS.
2. The ALB receives the incoming request.
3. The ALB forwards traffic according to the Ingress routing rules.
4. Kubernetes Services select the appropriate application pods.
5. Frontend and backend pods process the requests.
6. Backend pods communicate with MongoDB and other required services.

---

## 21. Kubernetes Resource Management

The application uses several Kubernetes resource types.

### Deployment

Deployments manage the desired number of application pod replicas.

The Kyra frontend and backend were configured with two replicas each.

### Service

Services provide stable networking endpoints for application pods.

They prevent clients from depending on individual pod IP addresses.

### Ingress

Ingress defines external HTTP routing rules and integrates with the AWS Load Balancer Controller.

### ConfigMap

ConfigMaps store non-sensitive application configuration such as the frontend/backend application URL.

### Secret

Kubernetes Secrets provide sensitive configuration to application containers.

In this project, the backend Secret was synchronized through External Secrets Operator.

---

## 22. External Secrets Authentication and Data Flow

External Secrets Operator integrates Kubernetes with AWS Systems Manager Parameter Store.

### Data flow

1. External Secrets Operator runs inside the EKS cluster.
2. SecretStore defines the external secret provider.
3. The operator authenticates with AWS using the configured IAM authentication mechanism.
4. ExternalSecret specifies which parameters should be retrieved.
5. ESO fetches the configured values from AWS SSM.
6. ESO creates or updates the target Kubernetes Secret.
7. Backend pods consume the synchronized Secret.

### Important security considerations

- Never commit secret values to GitHub.
- Avoid displaying secret contents in terminal output.
- Use IAM roles with minimum required permissions.
- Keep external secret configuration separate from actual secret values.
- Verify synchronization status without exposing credentials.

---

## 23. GitOps Reconciliation Process

Argo CD follows a reconciliation model.

It continuously compares:

- Desired state: Kubernetes manifests stored in GitHub.
- Actual state: Resources currently running inside Kubernetes.

### Reconciliation workflow

1. Argo CD monitors the configured Git repository.
2. It retrieves the Kubernetes manifests.
3. It compares the manifests with live cluster resources.
4. It identifies configuration differences.
5. It reports the Sync and Health status.
6. An authorized synchronization operation applies the desired state.

### Important terminology

| Term | Meaning |
|---|---|
| Desired State | Configuration defined in Git |
| Live State | Current configuration in Kubernetes |
| Synced | Git and cluster configurations match |
| OutOfSync | Git and cluster configurations differ |
| Healthy | Application resources are operational |
| Degraded | One or more resources are unhealthy |
| Reconciliation | Process of comparing and aligning desired and actual states |

---

## 24. Application Deployment and Rollback

Kubernetes Deployments support rolling updates when the container image or deployment specification changes.

### Deployment update workflow

1. Update the desired image tag in the Kubernetes manifest.
2. Commit and push the changes to GitHub.
3. Argo CD detects the manifest change.
4. Synchronize the application.
5. Kubernetes performs the Deployment update.
6. Verify the new pods and application health.

### Useful commands

Check rollout status:

```bash
kubectl rollout status deployment/kyra-frontend -n kyra
```

Check backend rollout:

```bash
kubectl rollout status deployment/kyra-backend -n kyra
```

View rollout history:

```bash
kubectl rollout history deployment/kyra-backend -n kyra
```

Rollback to the previous revision:

```bash
kubectl rollout undo deployment/kyra-backend -n kyra
```

**GitOps consideration:** When Argo CD manages a resource, make the corresponding rollback change in Git as well. Otherwise, Argo CD may reconcile the resource back to the Git-defined state.

---

## 25. High Availability and Scalability

The Kyra application was configured with multiple replicas for frontend and backend workloads.

### Availability considerations

- Multiple replicas reduce dependency on a single pod.
- Kubernetes Services distribute traffic across available endpoints.
- EKS worker nodes operate across multiple Availability Zones.
- AWS ALB provides an external entry point.
- Kubernetes Deployments manage pod replacement.

### Future improvements

- Configure Horizontal Pod Autoscaler.
- Configure resource requests and limits.
- Add pod anti-affinity rules.
- Add Pod Disruption Budgets.
- Verify replica distribution across Availability Zones.
- Configure appropriate health probes.
- Implement Cluster Autoscaler or Karpenter if required.

Note: Multiple replicas alone do not guarantee high availability. Node distribution, health checks, resource capacity and failure handling must also be configured.

---

## 26. Kubernetes Troubleshooting Reference

### Pod troubleshooting

```bash
kubectl get pods -n kyra
kubectl describe pod POD_NAME -n kyra
kubectl logs POD_NAME -n kyra
kubectl logs POD_NAME -n kyra --previous
```

### Deployment troubleshooting

```bash
kubectl get deployments -n kyra
kubectl describe deployment kyra-backend -n kyra
kubectl rollout status deployment/kyra-backend -n kyra
```

### Service troubleshooting

```bash
kubectl get services -n kyra
kubectl get endpoints -n kyra
kubectl get endpointslices -n kyra
```

### Ingress troubleshooting

```bash
kubectl get ingress -n kyra
kubectl describe ingress -n kyra
```

### External Secrets troubleshooting

```bash
kubectl get secretstore -n kyra
kubectl get externalsecret -n kyra
kubectl describe externalsecret kyra-backend-secrets -n kyra
```

### Argo CD troubleshooting

```bash
kubectl get pods -n argocd
kubectl get applications -n argocd
kubectl describe application kyra -n argocd
```

---

## 27. Kubernetes Resource Cleanup

Kubernetes resources that provision AWS infrastructure should be deleted carefully.

Examples include:

- Ingress resources.
- LoadBalancer-type Services.
- AWS Application Load Balancers.
- Target Groups.
- Associated Network Interfaces.

### Important cleanup sequence

1. Remove or delete application Ingress resources.
2. Allow the AWS Load Balancer Controller to clean up the associated ALB.
3. Verify the ALB and its network interfaces are deleted.
4. Remove application Deployments and Services.
5. Remove ExternalSecret and SecretStore resources.
6. Remove Argo CD resources.
7. Proceed with EKS and VPC infrastructure destruction through Terraform.

Avoid deleting Kubernetes-created network interfaces manually unless there is a verified orphaned resource and a safe recovery procedure.

---

## 28. Limitations and Future Improvements

The following improvements can strengthen the Kyra Kubernetes environment:

- Enable HTTPS using AWS Certificate Manager.
- Configure a custom domain.
- Enable automated Argo CD synchronization after validating the GitOps workflow.
- Configure Kubernetes resource requests and limits.
- Implement Horizontal Pod Autoscaling.
- Add readiness, liveness and startup probes.
- Configure pod anti-affinity.
- Implement centralized logging and monitoring.
- Add Kubernetes Network Policies.
- Improve IAM permissions using least-privilege policies.
- Configure disaster recovery and backup strategies.
- Integrate automated rollback and deployment verification.

These are improvement opportunities, not claims that the features have already been implemented.

---

## 29. Important Project Learning Outcomes

Through this phase, the following practical concepts were implemented and explored:

1. Deploying applications on Amazon EKS.
2. Managing Kubernetes workloads through Deployments.
3. Exposing applications using Services and Ingress.
4. Integrating AWS Load Balancer Controller with Kubernetes.
5. Managing application secrets using External Secrets Operator.
6. Integrating AWS SSM Parameter Store with Kubernetes.
7. Implementing GitOps using Argo CD.
8. Understanding desired-state and live-state reconciliation.
9. Troubleshooting Kubernetes pods and controllers.
10. Managing Kubernetes resources during cloud infrastructure cleanup.