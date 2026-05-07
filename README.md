# 🚀 Terraform Infrastructure as Code (IaC) Project

## 📌 Project Overview

This project demonstrates a complete Infrastructure as Code (IaC) setup using Terraform on AWS.

The project provisions:

- 🌐 VPC and Networking
- 💻 EC2 Instance
- 🪣 S3 Bucket
- 🗄️ RDS Database
- 🔐 Remote Backend using S3 + DynamoDB
- 📦 Modular Terraform Structure
- 🛡️ Policy-as-Code using OPA

This project follows industry-standard Terraform practices and demonstrates cloud automation, modularity, and infrastructure governance.

---

# 🏗️ Architecture

```text
                    ┌──────────────────┐
                    │   Terraform CLI  │
                    └────────┬─────────┘
                             │
                             ▼
                 ┌──────────────────────┐
                 │     AWS Provider     │
                 └────────┬─────────────┘
                          │
     ┌────────────────────┼────────────────────┐
     ▼                    ▼                    ▼
┌──────────┐       ┌────────────┐       ┌───────────┐
│   VPC    │       │    EC2     │       │    S3     │
└──────────┘       └────────────┘       └───────────┘
                          │
                          ▼
                    ┌──────────┐
                    │   RDS    │
                    └──────────┘

Remote State:
S3 Bucket + DynamoDB Locking

Policy Validation:
OPA (Open Policy Agent)
```

---

# 📁 Project Structure

```text
terraform-project/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── backend.tf
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── s3/
│   └── rds/
│
└── policy/
    └── policy.rego
```

---

# ⚙️ Prerequisites

Install the following tools:

- Terraform
- AWS CLI
- Git
- OPA CLI (Optional)

Verify installation:

```bash
terraform -v
aws configure
git --version
```

---

# ☁️ AWS Configuration

Configure AWS CLI:

```bash
aws configure
```

Provide:

- AWS Access Key
- AWS Secret Key
- Region → `ap-south-1`

---

# 🔐 Remote Backend Setup

Before running Terraform, manually create:

## 1️⃣ S3 Bucket

Example:

```text
vaishnavi-terraform-state
```

## 2️⃣ DynamoDB Table

Example:

```text
terraform-lock
```

Partition Key:

```text
LockID
```

Type:

```text
String
```

---

# ▶️ Terraform Commands

## Initialize Terraform

```bash
terraform init
```

## Validate Configuration

```bash
terraform validate
```

## Preview Infrastructure

```bash
terraform plan
```

## Create Infrastructure

```bash
terraform apply
```

## Destroy Infrastructure

```bash
terraform destroy
```

---

# 🧩 Modules Used

## 🌐 VPC Module

Creates:

- VPC
- Subnet
- Internet Gateway

## 💻 EC2 Module

Creates:

- EC2 instance inside subnet

## 🪣 S3 Module

Creates:

- S3 bucket for storage

## 🗄️ RDS Module

Creates:

- MySQL RDS instance

---

# 🛡️ Policy as Code (OPA)

OPA validates infrastructure policies.

Example policy:

```rego
package terraform

deny[msg] {
  input.resource_type == "aws_instance"
  not input.tags.Owner
  msg = "EC2 must have Owner tag"
}
```

Run OPA validation:

```bash
opa eval --input input.json --data policy/policy.rego "data.terraform.deny"
```

---

# 📊 Outputs

Example output:

```bash
vpc_id = "vpc-xxxxxxxx"
```

---

# 📸 Screenshots to Add

Add screenshots of:

- Terraform plan
- Terraform apply
- AWS Console resources
- OPA validation result

---

# 🎯 Learning Outcomes

By completing this project, I learned:

- Infrastructure as Code using Terraform
- AWS resource provisioning
- Modular Terraform architecture
- Remote backend configuration
- State locking with DynamoDB
- Policy-as-Code using OPA
- Cloud automation best practices

---

# 👩‍💻 Author

## Vaishnavi

Terraform | AWS | DevOps | Cloud Computing