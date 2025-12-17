# Terraform AWS Lab Project

This Terraform project provisions a basic AWS infrastructure including VPC, subnets, NAT gateway, security groups, EC2 instance, and an Application Load Balancer.

## Project Structure

lab1/
├── main.tf          # Main Terraform configuration
├── variables.tf     # Input variables (if any)
├── outputs.tf       # Output definitions (if any)
├── README.md        # Project documentation

## Infrastructure Overview

- **VPC**: `10.0.0.0/16`  
- **Subnets**:
  - Public: `10.0.1.0/24` in `us-east-1a`
  - Private: `10.0.2.0/24` in `us-east-1b`
- **Internet Gateway**: Allows outbound traffic from the public subnet
- **NAT Gateway**: Enables private subnet instances to access the internet
- **Security Groups**:
  - `lab-sg`: Allows HTTP (80) access to EC2
  - `lab-lb-sg`: Allows HTTP (80) access to the Load Balancer
- **EC2 Instance**: `t2.micro` web server
- **Application Load Balancer**: Forward traffic to EC2 instance
- **Target Group**: Health checks on `/` path

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5
- AWS account with proper permissions
- Git

## Getting Started

1. Clone the repository:

```bash
git clone https://github.com/hamdysabry/terraform-project.git
cd terraform-project/lab1
