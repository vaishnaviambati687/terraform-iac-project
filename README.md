# Terraform Infrastructure as Code (IaC) Project

## 🚀 Project Overview

This project demonstrates the implementation of a complete cloud infrastructure environment using Terraform on [Amazon Web Services](https://aws.amazon.com?utm_source=chatgpt.com) following Infrastructure as Code (IaC) principles.

The project provisions core cloud resources including:

* Virtual Private Cloud (VPC)
* Public Subnet
* Route Tables & Internet Gateway
* EC2 Compute Instance
* S3 Storage Bucket
* RDS Database
* Remote Terraform State Management
* Policy-as-Code using Open Policy Agent (OPA)

This implementation follows modular Terraform architecture to improve scalability, maintainability, and reusability.

---

# 📌 Objectives

* Automate infrastructure deployment using Terraform
* Implement reusable Terraform modules
* Configure remote backend state management
* Apply Policy-as-Code validation
* Demonstrate production-style IaC structure
* Maintain version-controlled infrastructure using GitHub

---

# 🏗️ Architecture Diagram

```text
                         ┌──────────────────────┐
                         │      Internet        │
                         └──────────┬───────────┘
                                    │
                         ┌──────────▼───────────┐
                         │   Internet Gateway   │
                         └──────────┬───────────┘
                                    │
                    ┌───────────────▼────────────────┐
                    │             VPC                │
                    │         10.0.0.0/16            │
                    └───────────────┬────────────────┘
                                    │
                   ┌────────────────▼────────────────┐
                   │         Public Subnet           │
                   │          10.0.1.0/24            │
                   └──────────────┬──────────────────┘
                                  │
                     ┌────────────▼────────────┐
                     │      EC2 Instance       │
                     │      Terraform Host     │
                     └─────────────────────────┘

        ┌─────────────────────┐     ┌─────────────────────┐
        │      S3 Bucket      │     │     RDS MySQL       │
        │  Remote State/File  │     │      Database       │
        └─────────────────────┘     └─────────────────────┘

        ┌──────────────────────────────────────────────┐
        │        DynamoDB State Lock Table             │
        └──────────────────────────────────────────────┘

        ┌──────────────────────────────────────────────┐
        │       OPA Policy-as-Code Validation          │
        └──────────────────────────────────────────────┘
```

---

# 🛠️ Technologies Used

| Technology                                           | Purpose                     |
| ---------------------------------------------------- | --------------------------- |
| Terraform                                            | Infrastructure Provisioning |
| [AWS](https://aws.amazon.com?utm_source=chatgpt.com) | Cloud Platform              |
| Open Policy Agent                                    | Policy-as-Code              |
| GitHub                                               | Version Control             |
| AWS S3                                               | Remote Terraform State      |
| DynamoDB                                             | State Locking               |
| EC2                                                  | Compute Resource            |
| RDS                                                  | Managed Database            |

---

# 📂 Project Structure

```text
terraform-project/
│
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── README.md
├── .gitignore
│
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── ec2/
│   ├── s3/
│   └── rds/
│
├── policy/
│   ├── policy.rego
│   └── input.json
│
└── screenshots/
```

---

# ⚙️ Infrastructure Components

## ✅ VPC Configuration

* Custom VPC creation
* CIDR block configuration
* Public subnet deployment
* Internet Gateway attachment
* Route table association

---

## ✅ Compute Resources

* EC2 instance provisioning
* Public subnet deployment
* SSH-enabled infrastructure
* Resource tagging

---

## ✅ Storage Services

* S3 bucket deployment
* Remote backend state storage
* Terraform state version management

---

## ✅ Database Services

* MySQL RDS instance deployment
* Automated provisioning
* Cloud-managed database setup

---

# 🔐 Remote Backend Configuration

Terraform remote backend is configured using:

* **Amazon S3** → Stores Terraform state file
* **DynamoDB** → Prevents concurrent state modification

Benefits:

* Team collaboration
* State consistency
* Infrastructure locking
* Centralized state management

---

# 🛡️ Policy-as-Code (OPA)

This project integrates Policy-as-Code using OPA.

### Example Policy:

* EC2 instances must contain mandatory tags
* Prevents non-compliant infrastructure deployment

### Sample Rego Policy

```rego
package terraform

deny[msg] {
  input.resource_type == "aws_instance"
  not input.tags.Owner
  msg = "EC2 instance must contain Owner tag"
}
```

---

# ▶️ Deployment Instructions

## Step 1 — Initialize Terraform

```bash
terraform init
```

---

## Step 2 — Validate Configuration

```bash
terraform validate
```

---

## Step 3 — Preview Infrastructure

```bash
terraform plan
```

---

## Step 4 — Deploy Infrastructure

```bash
terraform apply
```

---

## Step 5 — Destroy Infrastructure

```bash
terraform destroy
```

---

# 🔍 OPA Policy Validation

Run policy validation using:

```bash
opa eval --input input.json --data policy/policy.rego "data.terraform.deny"
```

---

# 📈 Key Features

✅ Modular Terraform Architecture

✅ Remote Backend Configuration

✅ Infrastructure Automation

✅ Policy-as-Code Enforcement

✅ Production-Style Folder Structure

✅ Cloud Security Best Practices

✅ Reusable Terraform Modules

---

# 🎯 Learning Outcomes

Through this project, the following cloud engineering concepts were implemented:

* Infrastructure as Code (IaC)
* Cloud Networking
* Terraform Modules
* Remote State Management
* Policy-as-Code
* Infrastructure Automation
* Version Control Integration
* AWS Resource Provisioning

---

# 🔮 Future Enhancements

* CI/CD integration using [GitHub Actions](https://github.com/features/actions?utm_source=chatgpt.com)
* Auto Scaling Groups
* Multi-environment deployment
* Terraform Workspaces
* Monitoring using [Amazon CloudWatch](https://aws.amazon.com/cloudwatch/?utm_source=chatgpt.com)
* Docker & Kubernetes integration

---

# 👩‍💻 Author

**Vaishnavi Ambati**
Cloud & DevOps Enthusiast
Terraform | AWS | Python
