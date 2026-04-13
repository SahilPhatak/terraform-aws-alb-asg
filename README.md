# AWS ALB + Auto Scaling Infrastructure using Terraform

## 📌 Overview
This project implements a highly available and scalable AWS architecture using Application Load Balancer (ALB) and Auto Scaling Groups (ASG) provisioned through Terraform.

The system distributes traffic across multiple EC2 instances and automatically scales based on demand.

---

## 🏗️ Architecture

- Application Load Balancer (ALB) exposed on port 80
- Multiple Target Groups:
  - Mobile
  - Laptop
  - Tablet
- Auto Scaling Groups for each target group
- Launch Templates for dynamic EC2 provisioning
- Multi-AZ deployment for high availability

### 🔄 Traffic Flow
User → ALB → Target Group → EC2 Instances (ASG)

---

## 🧩 Project Structure
# AWS ALB + Auto Scaling Infrastructure using Terraform

## 📌 Overview
This project implements a highly available and scalable AWS architecture using Application Load Balancer (ALB) and Auto Scaling Groups (ASG) provisioned through Terraform.

The system distributes traffic across multiple EC2 instances and automatically scales based on demand.

---

## 🏗️ Architecture

- Application Load Balancer (ALB) exposed on port 80
- Multiple Target Groups:
  - Mobile
  - Laptop
  - Tablet
- Auto Scaling Groups for each target group
- Launch Templates for dynamic EC2 provisioning
- Multi-AZ deployment for high availability

### 🔄 Traffic Flow
User → ALB → Target Group → EC2 Instances (ASG)

---

## 🧩 Project Structure
Module/Development/
├── main.tf
├── terraform.lock.hcl

Resources/
├── Loadbalancer/
├── Targetgroup/
├── Autoscaling/
├── Template/


---

## 🛠️ Tools & Technologies
- AWS (ALB, EC2, Auto Scaling, Target Groups,LoadBalancer)
- Terraform
- Linux

---

## ⚙️ Key Components

### 🌐 Application Load Balancer
- Handles incoming HTTP traffic
- Routes requests to appropriate target groups

---

### 🎯 Target Groups
- Mobile Target Group
- Laptop Target Group
- Tablet Target Group

Each target group is associated with its own Auto Scaling Group.

---

### 📈 Auto Scaling Groups
- Automatically adjusts number of EC2 instances
- Ensures high availability and fault tolerance
- Replaces unhealthy instances automatically

---

### 🖥️ Launch Templates
- Defines AMI, instance type, security groups
- Used by Auto Scaling Groups for instance creation

---

## ▶️ How to Run

```bash
cd Module/Development
terraform init
terraform plan
terraform apply