# Terraform – AWS VPC with Public/Private Subnets, Bastion Host & Private EC2

This project deploys a production-style AWS VPC infrastructure using Terraform, including:

- 🎯 Custom VPC
- 🌐 Public & Private Subnets (Multi-AZ)
- 🚪 Internet Gateway & NAT Gateways
- 🔒 Security Groups
- 🖥️ Bastion Host (Public EC2)
- 🛠️ Private EC2 instance (Accessible only via Bastion)
- 📡 Route Tables & Associations
- ⚙️ Terraform IaC following best practices

This infrastructure follows real-world DevOps architecture used in production.

---

## 🏗️ Architecture Diagram

              ```
                                               ┌───────────────────────────────┐
                                               │           Internet            │
                                               └───────────────┬───────────────┘
                                                               │
                                                    ┌──────────▼───────────┐
                                                    │   Internet Gateway   │
                                                    └──────────┬───────────┘
                                                               │
                                 ┌─────────────────────────────┼─────────────────────────────┐
                                 │                             │                             │
                          ┌──────▼───────┐         ┌───────────▼────────────┐       ┌────────▼────────┐
                          │ Public Subnet│         │ Public Subnet (AZ2)    │       │ NAT Gateway (2) │
                          │ (AZ1)        │         │ NAT Gateway (1)        │       └─────────────────┘
                          │ Bastion Host │         └────────────────────────┘
                          └──────┬───────┘
                                 │ (SSH)
                                 ▼
              ┌────────────────────────────────────┐
              │          Private Subnet (AZ1)      │
              │     EC2 App Server (No Public IP)  │
              └────────────────────────────────────┘
```

---

## 🚀 Project Features

✔ Fully automated AWS infrastructure  
✔ Secure private EC2 instance (no public IP)  
✔ Bastion host for SSH jump login  
✔ Multi-AZ architecture  
✔ NAT gateways for private subnet outbound internet  
✔ Modular, clean, production-grade Terraform code  
✔ Reusable variables + outputs  

---

## 📂 Repository Structure

```
terraform-aws-vpc-ec2-bastion/
├── main.tf
├── providers.tf
├── variables.tf
├── vpc.tf
├── subnets.tf
├── nat-gateway.tf
├── route-tables.tf
├── security-groups.tf
├── ec2.tf
├── outputs.tf
└── README.md
```

Each file follows a dedicated responsibility (best practice).

---

## 🛠️ Tools & Technologies

| Tool           | Purpose                          |
|----------------|----------------------------------|
| Terraform      | Infrastructure as Code           |
| AWS VPC        | Custom networking                |
| EC2            | Compute for bastion & private server |
| NAT Gateway    | Internet access for private subnets |
| Security Groups| Network security                 |
| AWS CLI        | Authentication & access          |

---

## 📦 Resources Created

### Networking
- 1 VPC
- 2 public subnets
- 2 private subnets
- 1 Internet Gateway
- 2 NAT Gateways
- Public & Private route tables
- Route table associations

### Compute
- 1 Bastion EC2 (Ubuntu)
- 1 App EC2 (Ubuntu, private subnet, no public IP)

### Security
- Bastion SG → SSH allowed only from your IP
- App SG → SSH allowed only from Bastion SG

---

## 🔧 Prerequisites

Make sure you have:

- **AWS Account**
- **IAM User** with programmatic access
- **Installed:**
  - Terraform ≥ 1.6
  - AWS CLI
- **Configured AWS credentials:**
  ```bash
  aws configure
  ```
- **Created EC2 Key Pair** (e.g. `dax-key`)

---

## ▶️ How to Use

### 1️⃣ Clone this repository

```bash
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>
```

### 2️⃣ Update variables (optional)

Edit `variables.tf` or create a `terraform.tfvars`:

```hcl
aws_region = "ap-south-1"
key_name   = "dax-key"
my_ip      = "YOUR_IP/32"
```

Find your IP:

```bash
curl ifconfig.me
```

### 3️⃣ Initialize Terraform

```bash
terraform init
```

### 4️⃣ Preview the infrastructure

```bash
terraform plan
```

### 5️⃣ Deploy the infrastructure

```bash
terraform apply
```

Type `yes` when asked.

---

## 🔑 Outputs After Apply

You will receive:

- VPC ID
- Public subnet IDs
- Private subnet IDs
- Bastion host public IP
- App server private IP

---

## 🖥️ SSH Access Instructions

### 1️⃣ SSH into the BASTION host:

```bash
ssh -i dax-key.pem ubuntu@<bastion_public_ip>
```

### 2️⃣ SSH into the PRIVATE EC2 (from bastion):

```bash
ssh ubuntu@<app_private_ip>
```

> **Note:** Because the private instance has no public IP, this is the ONLY secure way.

---

## 🧹 Destroy Infrastructure

To remove all resources:

```bash
terraform destroy
```

---

## 📌 Real-World Use Cases

This project teaches:

- Secure VPC design
- Multi-tier architecture
- Private server access via bastion
- Terraform IaC foundations
- AWS networking fundamentals

These are standard skills required in **DevOps engineer roles**.

---

## 🚀 Future Improvements (Optional)

You can expand the project by adding:

- [ ] S3 backend + DynamoDB state locking
- [ ] Application Load Balancer (ALB)
- [ ] RDS in private subnet
- [ ] Auto Scaling Groups (ASG)
- [ ] Terraform modules structure
- [ ] Jenkins pipeline to run Terraform automatically

I can help you add any of these if you want.

---

## 🙌 Author

**Dax Dobariya**  
DevOps Engineer (Fresher)  
**Tools:** AWS · Terraform · Docker · Kubernetes · Jenkins  
**GitHub:** [https://github.com/daxdobariya](https://github.com/daxdobariya)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## ⭐ Show Your Support

If you found this project helpful, please give it a ⭐ on GitHub!
