
```markdown
# ☁️ Terraform Beginner to Intermediate Project — By Muhammad Uzair Saeedi

This repository demonstrates how to use **Terraform** to provision AWS infrastructure step-by-step — starting from basic S3 bucket creation to launching an EC2 instance within a custom VPC.

The project is divided into:
- **Day-1:** S3 and Local File Configuration
- **Day-2:** VPC, Security Group, and EC2 Configuration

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
9. [Variables Configuration](#-variables-configuration)
10. [Outputs Configuration](#-outputs-configuration)
11. [Terraform Commands Reference](#-terraform-commands-reference)
12. [Verifying Resources](#-verifying-resources)
13. [Connecting to EC2 Instance](#-connecting-to-ec2-instance)
14. [Cleanup Instructions](#-cleanup-instructions)
15. [Learning Outcomes](#-learning-outcomes)
16. [Author](#-author)

---

## 🌍 Project Overview

This Terraform project automates the deployment of:

- **Day 1:** AWS S3 bucket and local file creation.
- **Day 2:** Complete AWS VPC setup including subnet, internet gateway, route table, security group, key pair, and EC2 instances.

---

## 📁 Folder Structure

```

terraform-beginner-to-intermediate/
│
├── Day-1/
│   ├── main.tf
│   ├── provider.tf
│   ├── s3.tf
│   ├── terraform.tf
│
├── Day-2/
│   ├── ec2.tf
│   ├── providers.tf
│   ├── terraform.tf
│   ├── variables.tf
│   ├── outputs.tf
│
└── README.md

````

---

## 🧰 Tools and Requirements

Make sure you have the following installed:
- ✅ [AWS Account](https://aws.amazon.com/)
- ✅ [AWS CLI](https://aws.amazon.com/cli/)
- ✅ [Terraform](https://developer.hashicorp.com/terraform/downloads)
- ✅ [Git](https://git-scm.com/)
- ✅ A public SSH key file (`terra-key-ec2.pub`) for EC2 access

---

## 💻 Install AWS CLI

### 🔹 Windows
👉 [AWS CLI MSI Installer](https://awscli.amazonaws.com/AWSCLIV2.msi)

### 🔹 macOS
```bash
brew install awscli
````

### 🔹 Ubuntu / Linux

```bash
sudo apt update
sudo apt install awscli -y
```

### ✅ Verify Installation

```bash
aws --version
```

---

## 🔑 Configure AWS Credentials

```bash
aws configure
```

Enter:

```
AWS Access Key ID [None]: <your-access-key>
AWS Secret Access Key [None]: <your-secret-key>
Default region name [None]: us-east-1
Default output format [None]: json
```

Verify:

```bash
cat ~/.aws/credentials
```

---

## 🛠️ Install Terraform

### 🔹 Windows

👉 [Terraform Windows Installer](https://developer.hashicorp.com/terraform/downloads)

### 🔹 macOS

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

### 🔹 Ubuntu / Linux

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

**Resources Created:**

* Local file: `automated.txt`
* S3 Bucket: `terraform-beginer-to-intermediate`

**Steps:**

```bash
cd Day-1
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```

Output:

```
Local file automated.txt created with text: Terraform by Uzair Day 1
S3 bucket successfully created in AWS.
```

---

## 🌐 Day 2 — VPC, Security Group, and EC2 Setup

**Resources Created:**

| Resource Type    | Name                                      |
| ---------------- | ----------------------------------------- |
| VPC              | uzair-custom-vpc                          |
| Subnet           | my-public-subnet                          |
| Internet Gateway | my-igw                                    |
| Route Table      | my-public-rt                              |
| Security Group   | automate-sg                               |
| EC2 Instances    | ec2-automated-micro, ec2-automated-medium |
| Key Pair         | terra-key-ec2                             |

**Steps to Run:**

```bash
cd Day-2
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
```

---

## 🧩 Variables Configuration

Defined in `variables.tf`:

```hcl
variable "ec2_instance_type" {
  default = "t2.micro"
  type    = string
}

variable "ec2_default_root_storage_size" {
  default = 10
  type    = number
}

variable "ec2_ami_id" {
  default = "ami-0360c520857e3138f"
  type    = string
}

variable "env" {
  default = "dev"
  type    = string
}
```

💡 **Note:**

* Root storage size automatically increases to **20GB** when `env = "prod"`.
* Two EC2 instances are created dynamically using `for_each` in Terraform.

---

## 📤 Outputs Configuration

Defined in `outputs.tf`:

```hcl
output "ec2_public_ip" {
  value = [for instance in aws_instance.my_instance : instance.public_ip]
}

output "ec2_public_dns" {
  value = [for instance in aws_instance.my_instance : instance.public_dns]
}

output "ec2_private_ip" {
  value = [for instance in aws_instance.my_instance : instance.private_ip]
}
```

After a successful deployment, Terraform will display:

```
Outputs:
ec2_public_ip = ["3.83.xx.xx", "3.91.xx.xx"]
ec2_public_dns = ["ec2-3-83-xx-xx.compute-1.amazonaws.com", "ec2-3-91-xx-xx.compute-1.amazonaws.com"]
ec2_private_ip = ["10.0.1.xx", "10.0.1.yy"]
```

---

## 🧱 Terraform Commands Reference

| Command                | Description                                           |
| ---------------------- | ----------------------------------------------------- |
| `terraform init`       | Initialize Terraform directory and download providers |
| `terraform fmt`        | Format Terraform files                                |
| `terraform validate`   | Validate configuration syntax                         |
| `terraform plan`       | Preview resources before creation                     |
| `terraform apply`      | Create or modify infrastructure                       |
| `terraform show`       | Show current state details                            |
| `terraform state list` | List managed resources                                |
| `terraform destroy`    | Delete all resources created by Terraform             |

---

## 🔍 Verifying Resources

* Go to **AWS Console → S3** → Confirm your bucket
* Go to **VPC Dashboard** → Confirm your custom VPC and subnet
* Go to **EC2 Dashboard** → Verify both instances (`ec2-automated-micro`, `ec2-automated-medium`)

---

## 🔐 Connecting to EC2 Instance

1. Copy the EC2 **Public IP** from outputs or AWS Console.
2. Run:

```bash
ssh -i "terra-key-ec2" ubuntu@<EC2_PUBLIC_IP>
```

3. You should see:

```
Welcome to Ubuntu 20.04 LTS
```

---

## 🧹 Cleanup Instructions

To destroy all created resources:

```bash
terraform destroy -auto-approve
```

---

## 🏷️ Learning Outcomes

By completing this project, you learned:

* How to install and configure **AWS CLI**
* How to install and use **Terraform**
* How to manage AWS infrastructure with IaC
* How to modularize Terraform configurations
* How to launch EC2 instances dynamically using variables
* How to configure networking (VPC, Subnet, SG, Routes)
* How to generate and use **SSH key pairs**

---

## 👨‍💻 Author

**Name:** Muhammad Uzair Saeedi
**Project:** Terraform Beginner to Intermediate
**Tools Used:** Terraform, AWS (S3, EC2, VPC), CLI
**Region:** us-east-1
**Level:** Beginner → Intermediate

---

### 🚀 “Automate Everything with Terraform — Simplify Your Cloud Journey” 🌍
