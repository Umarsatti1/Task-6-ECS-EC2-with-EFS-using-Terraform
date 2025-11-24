# ECS EC2 with ALB and EFS Deployment

## Project Overview

This project demonstrates deploying an **Nginx web server** on **ECS (EC2 launch type)** with an **Application Load Balancer (ALB)** and **Elastic File System (EFS)** for persistent storage using **Terraform**. The infrastructure is designed for **high availability, scalability, and monitoring**.

**Key Components:**

- **VPC**: Public and private subnets with NAT Gateway and Internet Gateway.
- **ALB**: Distributes incoming HTTP traffic to ECS tasks.
- **ECS Cluster**: EC2 launch type with autoscaling.
- **EFS**: Mounted to ECS containers for persistent shared storage.
- **ECR**: Docker image repository for Nginx.
- **CloudWatch Logs**: Monitors ECS task and container logs.
- **IAM Roles & Policies**: Least privilege access for ECS tasks and EC2 instances.

---

## Architecture Diagram

<p align="center">
  <img src="./images/Architecture Diagram.png" alt="Architecture Diagram" width="850">
</p>


**Highlights:**
- ALB receives HTTP traffic and forwards to ECS containers.
- ECS EC2 instances run Nginx containers and mount EFS.
- EFS ensures persistent and shared storage for containers.
- CloudWatch captures container logs for monitoring.

---

## Project Structure

    terraform-project/
    ├── terraform.tf          # Provider, version, S3 backend
    ├── main.tf               # Connects all modules together
    ├── variables.tf          # Root variables
    ├── outputs.tf            # Exposed outputs (ALB DNS)
    ├── terraform.tfvars      # User-supplied values
    └── modules/
        ├── vpc/
        ├── ecr/
        ├── task_definition/
        ├── efs/
        ├── ecs/
        └── alb/
---

## Terraform Modules Breakdown

### Root Module (`main.tf`)
- Orchestrates all submodules:
  - `vpc`
  - `ecr`
  - `efs`
  - `task_definition`
  - `ecs`
  - `alb`
- **terraform.tfvars**: Contains deployment variables (VPC CIDR, AMI, instance type, etc.).
- **terraform.tf**: Configures AWS provider and S3 backend for state storage.
- **outputs.tf**: Exposes ALB DNS name for accessing the application.

### VPC Module (`modules/vpc`)
- Creates a VPC with public and private subnets.
- Sets up Internet Gateway and NAT Gateways.
- Configures route tables and associations.
- Creates security groups:
  - **ALB SG**: Allows HTTP (80) and SSH (22) from Internet.
  - **ECS SG**: Allows HTTP (80) from ALB SG and SSH (22) from Internet.
  - **EFS SG**: Allows NFS (2049) from ECS SG.

### ECR Module (`modules/ecr`)
- Creates private ECR repository for Nginx Docker image.
- Image tag mutability set to `MUTABLE`.
- AES256 encryption enabled.

### EFS Module (`modules/efs`)
- Creates encrypted EFS file system.
- Configures mount targets in private subnets.
- Attaches security group allowing NFS traffic from ECS instances.
- Provides persistent shared storage for containers deployed in EC2 instances.

### Task Definition Module (`modules/task_definition`)
- Creates ECS task execution IAM role with:
  - `AmazonECSTaskExecutionRolePolicy`
  - Custom policy for EFS access.
- CloudWatch log group for ECS tasks.
- ECS task definition:
  - EC2 launch type.
  - Container: Nginx.
  - Mounts EFS volume to `/usr/share/nginx/html`.
  - Optional Health check: `curl -f http://localhost/ || exit 1`

### ECS Module (`modules/ecs`)
- Creates ECS cluster and EC2 launch type service.
- Launch template for EC2 instances:
  - AMI: Amazon Linux 2023 ECS-optimized
  - Security groups attached
- Auto Scaling Group: min/max/desired = 2
- ECS Service configuration:
  - Desired tasks: 2
  - Network configuration: public subnets
  - Load balancer attachment to ALB target group
  - Enables ECS execute command for debugging

### ALB Module (`modules/alb`)
- Creates Application Load Balancer.
- Listener on HTTP port 80.
- Target group type: IP.
- Health check path: `/` with 200 response expected.

### Docker Setup
- **Dockerfile**:
  - Base image: `nginx:stable-alpine`
  - Removes default Nginx config.
  - Copies custom `nginx.conf`.
  - Copies static website content into `/usr/share/nginx/html`.
- **nginx.conf**:
  - Serves files from `/usr/share/nginx/html`.
  - Returns 404 if file not found.
- **Static Website**:
  - Simple `index.html` to confirm ECS EC2 deployment.

---

## Deployment Steps

1. **Initialize Terraform**
```bash
terraform init
```

2. **Validate configuration**
```bash
terraform validate
```

3. **Preview Terraform plan**
```bash
terraform plan
```

4. **Apply Terraform code**
```bash
terraform apply
```
- Access the web application using the output ALB DNS name.

---

## Verifying EFS Mount

1. SSH into ECS EC2 instance:
```bash
ssh -i <key.pem> ec2-user@<EC2_PUBLIC_IP>
```

2. List Docker containers:
```bash
docker ps
```

3. Enter the Nginx container:
```bash
docker exec -it <container_id> sh
```

4. Verify EFS mount:
```bash
df -h | grep nginx
ls /usr/share/nginx/html
```

5. Test writing to EFS:
```bash
echo "Hello from EFS" > /usr/share/nginx/html/test.txt
cat /usr/share/nginx/html/test.txt
```
- Changes persist across all ECS EC2 instances.

---

## CloudWatch Logs

- Navigate to **CloudWatch > Logs > /nginx-server-task-definition** to monitor ECS task logs.
- Useful for troubleshooting container errors.

---

## Cleanup

To delete all resources:
```bash
terraform destroy
```

- Ensures complete teardown of AWS resources.

---

## Notes & Best Practices

- ECS uses **EC2 launch type** for flexibility.
- ALB ensures high availability across multiple availability zones.
- EFS provides **persistent shared storage** for containers.
- Security groups enforce least privilege access.
- IAM roles provide minimal permissions for ECS tasks and EC2 instances.
- CloudWatch monitoring is integrated for observability.