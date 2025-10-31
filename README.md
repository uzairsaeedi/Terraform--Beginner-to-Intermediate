# ☁️ Terraform Beginner to Intermediate Project — By Muhammad Uzair Saeedi

This repository demonstrates how to use **Terraform** to provision AWS infrastructure step-by-step — starting from basic S3 bucket creation to launching an EC2 instance within a custom VPC.  
The project is divided into **Day-1** (S3 configuration) and **Day-2** (VPC + EC2 configuration).

---

## 🧭 Table of Contents
1. [Project Overview](#-project-overview)
2. [Folder Structure](#-folder-structure)
3. [Tools and Requirements](#-tools-and-requirements)
4. [Install AWS CLI](#-install-aws-cli)
5. [Configure AWS Credentials](#-configure-aws-credentials)
6. [Install Terraform](#-install-terraform)
7. [Day 1 – S3 and Local File Setup](#-day-1--s3-and-local-file-setup)
8. [Day 2 – VPC, Security Group, and EC2 Setup](#-day-2--vpc-security-group-and-ec2-setup)
9. [Terraform Commands Reference](#-terraform-commands-reference)
10. [Verifying Resources](#-verifying-resources)
11. [Connecting to EC2 Instance](#-connecting-to-ec2-instance)
12. [Cleanup Instructions](#-cleanup-instructions)
13. [Learning Outcomes](#-learning-outcomes)
14. [Author](#-author)

---

## 🌍 Project Overview

This Terraform project automates the deployment of:
- **Day 1:** AWS S3 bucket and local file creation.
- **Day 2:** Complete AWS VPC setup, including subnet, internet gateway, route table, security group, key pair, and EC2 instance.

---

## 📁 Folder Structure

```
terraform-beginner-to-intermediate/
│
├── Day-1/
│   ├── main.tf          # local file configuration
│   ├── provider.tf          # region configuration
│   ├── s3.tf          # S3 bucket configuration
│   ├── terraform.tf          # provider configuration
│
├── Day-2/
│   ├── ec2.tf          # VPC, subnet, EC2, key pair, and security group
│   ├── providers.tf          # region configuration
│   ├── terraform.tf          # provider configuration
│
└── README.md            # Documentation file
```

---

## 🧰 Tools and Requirements

Before you begin, make sure you have the following installed:

- ✅ [AWS Account](https://aws.amazon.com/)
- ✅ [AWS CLI](https://aws.amazon.com/cli/)
- ✅ [Terraform](https://developer.hashicorp.com/terraform/downloads)
- ✅ [Git](https://git-scm.com/)
- ✅ A public SSH key file (`terra-key-ec2.pub`) for EC2 access

---

## 💻 Install AWS CLI

### 🔹 For Windows
Download and install from:
👉 [AWS CLI MSI Installer](https://awscli.amazonaws.com/AWSCLIV2.msi)

### 🔹 For macOS
```bash
brew install awscli
```

### 🔹 For Ubuntu / Linux
```bash
sudo apt update
sudo apt install awscli -y
```

### ✅ Verify Installation
```bash
aws --version
```
Example output:
```
aws-cli/2.17.0 Python/3.11.0 Linux/5.15.0-1030-aws botocore/2.17.0
```

---

## 🔑 Configure AWS Credentials

Run the following command:
```bash
aws configure
```

Enter your credentials:
```
AWS Access Key ID [None]: <your-access-key>
AWS Secret Access Key [None]: <your-secret-key>
Default region name [None]: us-east-1
Default output format [None]: json
```

Verify your configuration:
```bash
cat ~/.aws/credentials
```

Example:
```
[default]
aws_access_key_id = AKIAxxxxxxx
aws_secret_access_key = wJalrXUtnxxxxxxx
```

---

## 🛠️ Install Terraform

### 🔹 For Windows
Download from:
👉 [Terraform Windows Installer](https://developer.hashicorp.com/terraform/downloads)

### 🔹 For macOS
```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

### 🔹 For Ubuntu / Linux
```bash
sudo apt update && sudo apt install -y gnupg software-properties-common curl
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform -y
```

### ✅ Verify Installation
```bash
terraform -version
```

---

## ☁️ Day 1 — S3 and Local File Setup

In this step, we:
- Created a local file `automated.txt`
- Configured AWS provider
- Created an S3 bucket named `terraform-beginer-to-intermediate`

### 🔹 Steps to Run

```bash
cd Day-1
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```

### ✅ Resources Created
- `local_file.my_file`
- `aws_s3_bucket.my_bucket`

### 🧾 Output
Local file `automated.txt` created with text:
```
Terraform by Uzair Day 1
```
S3 bucket successfully created in AWS.

---

## 🌐 Day 2 — VPC, Security Group, and EC2 Setup

In this step, we:
- Created a **Custom VPC**
- Created a **Public Subnet**
- Added an **Internet Gateway**
- Configured a **Route Table**
- Created a **Security Group** with open inbound ports (22, 80, 443, 8000)
- Created a **Key Pair**
- Launched an **EC2 Instance**

### 🔹 Generate SSH Key Pair (For EC2 Access)
Before running the Terraform code, generate a new SSH key pair using the command below:

```bash
ssh-keygen -t rsa -b 2048 -f terra-key-ec2
```
This will generate:
- `terra-key-ec2` → Private key (keep safe, used to connect to EC2)
- `terra-key-ec2.pub` → Public key (uploaded to AWS via Terraform)

Make sure both files exist in your project folder before proceeding.

### 🔹 Steps to Run

```bash
cd Day-2
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```

### ✅ Resources Created
| Resource Type | Name |
|----------------|------|
| VPC | uzair-custom-vpc |
| Subnet | my-public-subnet |
| Internet Gateway | my-igw |
| Route Table | my-public-rt |
| Security Group | automate-sg |
| EC2 Instance | ec2-automated |
| Key Pair | terra-key-ec2 |

---

## 🧱 Terraform Commands Reference

| Command | Description |
|----------|--------------|
| `terraform init` | Initialize Terraform directory and download providers |
| `terraform fmt` | Format Terraform files |
| `terraform validate` | Validate configuration syntax |
| `terraform plan` | Preview resources before creation |
| `terraform apply` | Create or modify infrastructure |
| `terraform show` | Show current state details |
| `terraform state list` | List managed resources |
| `terraform destroy` | Delete all resources created by Terraform |

---

## 🔍 Verifying Resources

After applying the configurations:
- Go to **AWS Console → S3** → Confirm `terraform-beginer-to-intermediate` bucket
- Go to **VPC Dashboard** → Confirm your custom VPC and subnet
- Go to **EC2 Dashboard** → Verify instance named `ec2-automated`

---

## 🔐 Connecting to EC2 Instance

1. Copy the EC2 **Public IP** from AWS Console.
2. Run the following command:
```bash
ssh -i "terra-key-ec2" ubuntu@<EC2_PUBLIC_IP>
```
3. Once connected, you should see:
```
Welcome to Ubuntu 20.04 LTS
```

---

## 🧹 Cleanup Instructions

To delete all created resources and avoid AWS charges:
```bash
terraform destroy -auto-approve
```

---

## 🏷️ Learning Outcomes

By completing this project, you learned:
- How to install and configure **AWS CLI**
- How to install and use **Terraform**
- How to create and manage AWS infrastructure using Infrastructure as Code (IaC)
- How to organize Terraform files modularly by day and purpose
- How to securely launch an **EC2 instance** in a custom **VPC**
- How to generate SSH key pairs for EC2 access

---

## 👨‍💻 Author

**Name:** Muhammad Uzair Saeedi  
**Project:** Terraform Beginner to Intermediate  
**Tools Used:** Terraform, AWS (S3, EC2, VPC), CLI  
**Region:** `us-east-1`  
**Level:** Beginner → Intermediate  

---

### 🚀 “Automate Everything with Terraform — Simplify Your Cloud Journey” 🌍
