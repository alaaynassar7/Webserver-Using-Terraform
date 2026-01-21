---

# 🚀 Webserver Using Terraform & Ansible

A hands-on DevOps project demonstrating how to deploy a **secure and automated web server** on **AWS EC2 instances** using **Terraform** for infrastructure provisioning and **Ansible** for configuration management.  

This project emphasizes **Infrastructure as Code (IaC), configuration automation, and cloud deployment best practices**.

---
<img width="1600" height="900" alt="image" src="https://github.com/user-attachments/assets/96534256-4df5-40e3-ae4e-16947505917a" />

---
## 🧭 Project Overview

The objective of this project is to automatically provision and configure a web server environment with:

- 🖥️ **Nginx Web Server**
- 🔐 **HTTPS with self-signed SSL**
- 🟢 **Ubuntu or Amazon Linux 2** as the base OS
- ⚡ **Custom landing page** with personal branding

Terraform handles **VPC, Subnet, Security Group, and EC2 provisioning**, while Ansible handles **software installation, SSL setup, and webpage deployment**.

---

## 🔌 Web Endpoints

The web server provides:

| Endpoint | Description |
|---------|-------------|
| `/`     | Landing page with custom welcome message |
| `/info` | Project description and automated deployment details |

**Example greeting displayed:**

> Hello from Alaa's Web Server!  
> Welcome to my auto-deployed web server using Terraform, Ansible, and Ubuntu!  

---

## 🏗️ Architecture Overview

- ☁️ **AWS EC2** – Compute environment for web server  
- 🌐 **VPC & Subnet** – Network segmentation  
- 🔒 **Security Groups** – Controlled access (SSH, HTTP, HTTPS)  
- 🔁 **Terraform Modules** – Reusable IaC components (EC2, Subnet)  
- 📄 **Ansible Playbook** – Automated configuration of Nginx, SSL, and landing page  
- 📦 **Remote State Management** – S3 backend with DynamoDB locking  
- 🖌️ **Custom CSS Landing Page** – Styled HTML page with welcome message and image  

---

## 🧰 Tech Stack

| Category           | Tool/Service                    |
|-------------------|---------------------------------|
| Cloud Provider     | AWS (EC2, VPC, S3)              |
| Provisioning       | Terraform                        |
| Configuration      | Ansible                          |
| Web Server         | Nginx                             |
| Operating System   | Ubuntu / Amazon Linux 2           |
| Remote State       | S3 + DynamoDB                     |

---
## 📂 Project Structure

```text
terraform/
├── modules/
│   ├── ec2/
│   │   ├── data.tf
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   └── subnet/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
├── backend.tf
├── locals.tf
├── main.tf
├── module.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars.json
├── playbook.yaml
├── my-terraform-key.pem
└── .terraform.lock.hcl
```
---

## 🔧 Deployment Steps

### 1️⃣ Initialize Terraform

```bash
terraform init
```
---
### 2️⃣ Plan and Apply Infrastructure
```bash
terraform plan
terraform apply -auto-approve
```
---

### 3️⃣ Verify Access
Terraform outputs the public IP of your web server after deployment.
Access the application using:
```bash
https://<PUBLIC_IP>
http://<PUBLIC_IP>
```
---

### 🔐 Security Notes

-SSH (22) for administrative access

-HTTP (80) for basic web access

-HTTPS (443) for secure encrypted traffic

-Security Groups are configured following least-privilege access principles.

---
### 🖥️ Landing Page

-The deployed web server automatically serves a custom landing page:

-Greeting: Hello from Alaa's Web Server!

-Description: Auto-deployed using Terraform and Ansible on Ubuntu.

-Project Info: Explains Infrastructure as Code and automated configuration.

-Image: Replaceable illustration displayed on the page

---
### 🧹 Cleanup

To avoid unnecessary AWS costs, destroy all Terraform-managed resources:
```bash
terraform destroy -auto-approve
```


