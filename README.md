# Production-Grade Highly Available E-Commerce Architecture on AWS

This project demonstrates a **scalable, secure, and highly available cloud architecture** deployed using the **AWS CLI**.

The infrastructure simulates a **production e-commerce platform** with global content delivery, web security protection, and automated scaling.

---

# Architecture Overview

This architecture uses a **multi-layer design** with CDN, security, load balancing, compute, storage, and database layers.

User Request Flow:

Users → CloudFront CDN → AWS WAF → Application Load Balancer → EC2 Auto Scaling → Shared Storage (EFS) → Database (RDS)

---

# Core AWS Services Used

* Amazon VPC
* Amazon EC2
* Auto Scaling Group
* Application Load Balancer
* Amazon RDS (MySQL)
* Amazon EFS
* Amazon S3
* Amazon CloudFront
* AWS WAF
* IAM
* AWS CLI

---

# Key Architecture Features

### High Availability

* Multi Availability Zone deployment
* Load balanced traffic
* Auto Scaling EC2 instances

### Global Content Delivery

CloudFront CDN distributes content globally with edge caching.

### Security Layers

Multiple security layers protect the application:

CloudFront → AWS WAF → ALB Security Group → EC2 Security Group → RDS Security Group

### Scalability

Auto Scaling dynamically increases or decreases EC2 instances based on traffic load.

---

# Project Architecture Diagram

See: `/architecture/architecture-diagram.md`

---

# Deployment

All infrastructure was deployed using **AWS CLI commands**.

Deployment steps are documented here:

`docs/deployment-order.md`

---

# Security Design

Security architecture documentation:

`docs/security-design.md`

---

# Troubleshooting

Real troubleshooting steps encountered during deployment:

* CloudFront configuration errors
* IAM permission errors
* WAF deployment issues
* JSON encoding problems

# Troubleshooting

Several real-world infrastructure issues were encountered and resolved during deployment.

Major troubleshooting scenarios included:

- SSM connection failure
- IAM permission errors
- CloudFront distribution configuration errors
- WAF CLI issues
- JSON encoding problems in Windows

Detailed troubleshooting documentation is available in the `troubleshooting` directory.

# Cost Optimization

Cost reduction strategies used in this architecture:

* No NAT Gateway
* Free tier EC2
* Free tier RDS
* Limited CloudFront usage

---

# Future Improvements

Potential upgrades:

* Infrastructure as Code with Terraform
* CI/CD Pipeline
* HTTPS with ACM
* Route53 Custom Domain
* Blue-Green deployments
* Multi-region disaster recovery

---

# Author

Cloud Infrastructure Project built using AWS CLI for learning **production-grade DevOps architecture design**.

Suvo Biswas