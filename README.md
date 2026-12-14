# Task-3-Elevate-Labs-Terraform-Docker
Task 3 – Terraform Infrastructure as Code (IaC) project using Terraform and Docker to automate Nginx web server deployment. This project demonstrates infrastructure provisioning, Docker container management, website customization, and automated deployment.

<img width="1017" height="611" alt="Screenshot 2026-12-14 211705" src="https://github.com/user-attachments/assets/36b6106a-2b23-4b8b-8fe0-6aedffa1e060" />

<img width="1912" height="1017" alt="Screenshot 2026-12-14 211125" src="https://github.com/user-attachments/assets/39c1a10d-500a-4474-90ef-1ec8ff964abf" />

<img width="1917" height="1015" alt="Screenshot 2026-12-14 211200" src="https://github.com/user-attachments/assets/c747b904-1d20-42fe-b8a9-1f066b025448" />

# Elevate Labs – Task 3: Infrastructure as Code (IaC) with Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform and Docker. The main objective is to automate the provisioning of local Docker containers using Terraform instead of manually creating containers through Docker commands.

In this project, I created two independent web applications using Nginx Docker containers. Both applications use the same Nginx Docker image but run separately on different host ports.

## Objective

- Learn Infrastructure as Code (IaC).
- Understand Terraform and Docker integration.
- Provision Docker containers using Terraform.
- Deploy multiple web applications using separate containers.
- Understand Terraform initialization, planning, applying, and destroying infrastructure.

## Technologies Used

| Technology | Purpose |
|---|---|
| Terraform v1.17.3 | Infrastructure automation |
| Docker 29.10.1 | Container platform |
| Docker Desktop | Local Docker environment |
| Nginx Alpine | Web server |
| HTML & CSS | Frontend development |
| Git & GitHub | Version control and project submission |
| Windows 10 | Operating system |

## Project Architecture

Terraform communicates with Docker Desktop through the Docker provider.

Terraform provisions one Nginx Docker image and two independent Docker containers.

**Application 1**
- Container Name: `elevate-app-1`
- Docker Image: `nginx:alpine`
- Host Port: `8081`
- Container Port: `80`
- Website File: `website1.html`
- URL: http://localhost:8081

**Application 2**
- Container Name: `elevate-app-2`
- Docker Image: `nginx:alpine`
- Host Port: `8082`
- Container Port: `80`
- Website File: `website2.html`
- URL: http://localhost:8082

Both containers use separate HTML files mounted into the Nginx web root in read-only mode.

## Project Folder Structure

```text
Task 3 - Terraform IaC/
│
├── main.tf
├── website1.html
├── website2.html
├── README.md
├── .gitignore
├── .terraform.lock.hcl
│
├── Screenshots/
│   ├── terraform-init.png
│   ├── terraform-plan.png
│   ├── terraform-apply.png
│   ├── docker-containers.png
│   ├── application1.png
│   └── application2.png
│
└── execution-logs.txt
```

Note: `.terraform/`, `terraform.tfstate`, and `terraform.tfstate.backup` are generated locally and should not be committed to GitHub.

## Implementation Steps

### Step 1: Install Terraform

Downloaded and installed Terraform v1.17.3 on Windows.

Verified the installation using:

```powershell
terraform --version
```

### Step 2: Install and Configure Docker

Installed Docker Desktop and started the Docker Engine.

Verified Docker installation:

```powershell
docker --version
docker ps
```

### Step 3: Configure Terraform Docker Provider

Created the `main.tf` file and configured the Docker provider.

Provider configuration:
- Provider source: `kreuzwerker/docker`
- Provider version: `~> 3.0`
- Docker connection: Windows Docker Engine named pipe.

### Step 4: Configure Docker Infrastructure

Created Terraform resources for:

1. Docker Nginx image (`nginx:alpine`).
2. First Docker container (`elevate-app-1`).
3. Second Docker container (`elevate-app-2`).

Configured separate port mappings and HTML file mounts for both containers.

### Step 5: Create Web Applications

Created two customized HTML web pages:

- `website1.html` – First DevOps project website.
- `website2.html` – Second DevOps application dashboard.

Both websites are served by independent Nginx containers.

### Step 6: Initialize Terraform

Downloaded and initialized the required Terraform provider.

```powershell
terraform init
```

### Step 7: Format and Validate Configuration

Formatted the Terraform configuration:

```powershell
terraform fmt
```

Validated the configuration:

```powershell
terraform validate
```

### Step 8: Generate Execution Plan

Reviewed the infrastructure changes before deployment:

```powershell
terraform plan
```

### Step 9: Deploy Infrastructure

Provisioned the Docker infrastructure:

```powershell
terraform apply
```

Entered `yes` when Terraform requested confirmation.

Terraform created the Nginx image and both Docker containers.

### Step 10: Verify Docker Containers

Checked the running containers:

```powershell
docker ps
```

Verified the containers and port mappings:

- `elevate-app-1` – 8081:80
- `elevate-app-2` – 8082:80

### Step 11: Verify Applications in Browser

Opened both applications in Google Chrome:

**Application 1:** http://localhost:8081

**Application 2:** http://localhost:8082

Both applications were successfully deployed and verified.

### Step 12: Terraform State Management

Terraform maintains a state file to track the resources it manages.

Useful commands:

```powershell
terraform state list
terraform state show docker_container.app1
terraform state show docker_container.app2
```

### Step 13: Destroy Infrastructure

Terraform can remove the resources it created.

```powershell
terraform destroy
```

Enter `yes` when prompted to confirm resource destruction.

Note: Run this command only when you want to remove the deployed infrastructure.

## Important Terraform Commands

| Command | Purpose |
|---|---|
| `terraform init` | Initialize Terraform |
| `terraform fmt` | Format configuration |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Create infrastructure |
| `terraform state list` | List managed resources |
| `terraform state show` | Display resource details |
| `terraform destroy` | Remove infrastructure |

## Project Results

Successfully completed the local infrastructure provisioning using Terraform and Docker.

- Created two independent Nginx Docker containers.
- Deployed two customized HTML web applications.
- Configured separate port mappings.
- Automated container provisioning using Terraform.
- Verified both applications through a web browser.
- Learned Terraform provider configuration and state management.

## Key Learnings

Through this project, I learned:

- Fundamentals of Infrastructure as Code.
- How Terraform communicates with Docker.
- How to create Docker resources using Terraform.
- How to manage multiple containers.
- How port mapping and volume mounting work.
- How to use Terraform plan, apply, state, and destroy commands.

## Conclusion

This project helped me understand how Infrastructure as Code simplifies infrastructure management and automation.

By integrating Terraform with Docker, I successfully provisioned and deployed two independent Nginx web applications on my local Windows machine.

**Project:** Elevate Labs – DevOps Internship – Task 3

**Created by:** Pradeep Kumar

**GitHub:** https://github.com/pradeepgola954-oss





