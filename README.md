# Terraform POC - Learning and Practice

A proof of concept project to learn and practice Terraform using LocalStack for AWS simulation.

## Technologies Used

- **Terraform** - Infrastructure as Code tool
- **LocalStack** - Local AWS cloud stack for testing
- **Docker** - Container platform to run LocalStack
- **AWS Provider** - Terraform provider for AWS resources

## Prerequisites

1. **Docker Desktop** - Download from https://www.docker.com/products/docker-desktop/
2. **Terraform** - Download from https://www.terraform.io/downloads or install via Chocolatey:
   ```
   choco install terraform
   ```

## Setup Steps

### 1. Start LocalStack
```bash
docker-compose up -d
```

### 2. Verify LocalStack is Running
```bash
curl http://localhost:4566/_localstack/health
```

### 3. Initialize Terraform
```bash
terraform init
```

### 4. Plan Deployment
```bash
terraform plan
```

### 5. Apply Configuration
```bash
terraform apply
```

### 6. Verify S3 Bucket Creation
```bash
aws --endpoint-url=http://localhost:4566 s3 ls
```

### 7. Clean Up Resources
```bash
terraform destroy
```

### 8. Stop LocalStack
```bash
docker-compose down
```

## Project Structure

- `main.tf` - Main Terraform configuration with provider and resources
- `variables.tf` - Input variables for customization
- `outputs.tf` - Output values displayed after deployment
- `docker-compose.yml` - LocalStack configuration
- `.gitignore` - Excludes Terraform state files from version control

## What This Creates

- An S3 bucket with a unique name using random suffix
- Demonstrates basic Terraform concepts: providers, resources, variables, outputs