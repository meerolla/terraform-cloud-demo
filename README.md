# Terraform AWS Cloud Infrastructure Demo

This project demonstrates **Infrastructure as Code (IaC)** using **Terraform to provision AWS infrastructure**.

It creates a basic cloud environment including:

- VPC
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- EC2 Instance
- Automated server setup using `user_data`

This repository is intended as a **learning project for Terraform and AWS** and as a **portfolio demo for Cloud/DevOps roles**.

---

## Architecture

Internet  
↓  
Internet Gateway  
↓  
Public Subnet  
↓  
EC2 Instance  
↓  
Apache Web Server  

---

## Technologies Used

- Terraform
- AWS EC2
- AWS VPC
- AWS CLI
- Linux
- Apache Web Server

---

## Repository Structure

terraform-cloud-demo/

main.tf  
provider.tf  
variables.tf  
outputs.tf  
user_data.sh  
README.md  

| File | Description |
|-----|-------------|
| main.tf | Terraform infrastructure resources |
| provider.tf | Terraform AWS provider configuration |
| variables.tf | Input variables |
| outputs.tf | Terraform outputs |
| user_data.sh | EC2 bootstrap script |

---

## Prerequisites

### Install Terraform

```
sudo apt update
sudo apt install wget unzip

wget https://releases.hashicorp.com/terraform/1.7.5/terraform_1.7.5_linux_amd64.zip
unzip terraform_1.7.5_linux_amd64.zip
sudo mv terraform /usr/local/bin/
```

Verify:

```
terraform -version
```

---

### Install AWS CLI

```
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
```

Verify:

```
aws --version
```

---

## Configure AWS Credentials

Create an IAM user with **programmatic access**.

Then run:

```
aws configure
```

Provide:

- AWS Access Key ID
- AWS Secret Access Key
- Default region (example: us-east-1)
- Default output format (json)

Test configuration:

```
aws sts get-caller-identity
```

---

## Running the Terraform Project

Initialize Terraform:

```
terraform init
```

Validate configuration:

```
terraform validate
```

Preview infrastructure changes:

```
terraform plan
```

Apply infrastructure:

```
terraform apply
```

Type:

```
yes
```

---

## Verify Deployment

Open AWS Console → EC2 → Instances.

Find the instance created by Terraform and copy the **Public IPv4 Address**.

Open in browser:

```
http://<PUBLIC_IP>
```

Expected output:

```
Hello from Terraform Demo
Instance: i-xxxxxxxx
```

---

## Destroy Infrastructure

Always destroy resources after testing to avoid AWS charges.

```
terraform destroy
```

Type:

```
yes
```

---

## Estimated Cost

For short testing sessions:

| Resource | Cost |
|--------|------|
| VPC | Free |
| Subnets | Free |
| Security Groups | Free |
| EC2 (t3.micro) | ~$0.01/hour |

Typical demo cost for **1 hour testing**:

~$0.01

---

## Learning Goals

This project demonstrates:

- Infrastructure as Code using Terraform
- AWS networking basics
- Automated infrastructure provisioning
- Reproducible cloud environments

---

## Future Improvements

Possible enhancements:

- Add Application Load Balancer
- Add Auto Scaling Group
- Deploy Docker containers
- Integrate CI/CD with GitHub Actions
- Deploy Kubernetes (EKS)

---

## Author

Mallesh Meerolla  
Cloud / Linux / Automation Engineer
