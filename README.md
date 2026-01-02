# Terraform Training — AWS Infrastructure Automation (Hands-On Lab Series)

This repository contains my complete Terraform learning and implementation journey,
covering fundamentals to production-style, modular, and backend-managed infrastructure
deployments on AWS.

The projects inside this repository were built and tested on Ubuntu (WSL) using
AWS CLI, Terraform, and real-world DevOps workflows.

---

## 🎯 Learning Objectives

Through these hands-on labs I practiced:

- Infrastructure as Code (IaC) using Terraform
- AWS infrastructure automation and provisioning
- VPC networking, routing, and internet connectivity
- Secure EC2 provisioning with SSH key-pair authentication
- Writing reusable Terraform code using variables and outputs
- Building modular Terraform architecture (Network + Compute layers)
- Implementing S3 remote backend with DynamoDB state-locking
- Safely destroying and cleaning infrastructure without drift
- Troubleshooting real infrastructure and state-management scenarios

This repository represents practical, production-aligned Terraform experience.

---
terraform-training/
├── day4-ec2-vpc-basic/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
│ └── README.md
│
├── day7-modular-terraform/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
│ ├── modules/
│ │ ├── vpc/
│ │ └── ec2/
│ └── README.md
│
├── day6-remote-backend/
│ ├── main.tf (S3 backend + DynamoDB state-locking)
│
└── docs/
├── Terraform_Training_Summary.pdf
└── Terraform_Concepts_Explained.pdf

Each folder represents a learning milestone and independent Terraform lab.

---

## 🧩 Project Breakdown

### ✅ Day-4 — VPC + EC2 Terraform Basics

Includes:

- Custom VPC
- Public Subnet
- Internet Gateway
- Route Table + Association
- Security Group (SSH + HTTP)
- EC2 Instance (t3.micro / Free-tier)

Focus Areas:

- Terraform workflow (`init / plan / apply / destroy`)
- Variables & Outputs
- Basic AWS provisioning
- SSH + network validation

---

### ✅ Day-7 — Modular Terraform Architecture (Production-Style)

Includes:

**VPC Module (Network Layer)**

- VPC  
- Public Subnet  
- IGW & Routing  

**EC2 Module (Compute Layer)**

- Security Group  
- Key-Pair  
- EC2 Instance  

**Root Module**

- Wires modules together
- Passes outputs between modules

Focus Areas:

- Reusable Terraform modules
- Clean separation of layers
- Output-driven infrastructure wiring
- Enterprise-style IaC design

---

### ✅ Day-6 — Remote Backend (Team-Safe Terraform)

Configured:

- S3 bucket (remote Terraform state)
- Versioning enabled
- DynamoDB table (state-locking)

Benefits:

- Centralized state storage
- Team collaboration support
- Safe execution locking
- State recovery via version history

Troubleshooting handled:

- S3 versioned bucket deletion protection
- Missing lock-table conflict resolution
- Lock-less backend teardown (controlled)

---

## 🛠️ Technologies & Tools

- Terraform
- AWS (EC2, VPC, S3, DynamoDB)
- AWS CLI
- Linux / Ubuntu WSL
- Git & GitHub

---

## 🚀 How to Use These Projects

Clone the repository:


> Only destroy using Terraform (not AWS console) to avoid state drift.

---

## 🧠 Key Concepts Practiced

- IaC principles
- Terraform state management
- Environment-safe infrastructure lifecycle
- Modular & reusable code structure
- Remote state migration
- Real-world troubleshooting scenarios

This repository reflects practical DevOps cloud automation skills.

---

## ✨ Future Enhancements (Planned)

- Multi-environment support (Workspaces + tfvars)
- Private subnet + NAT + Bastion host
- ALB + Auto Scaling Group
- Terraform CI/CD pipeline (Jenkins / GitHub Actions)
- Application deployment via user-data

---

## 👤 Author

**Nikhil T N**  
Cloud & DevOps Learner — AWS | Terraform | Linux



## 📂 Repository Structure

