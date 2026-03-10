# Security Design

Security is implemented in multiple layers.

Internet → CloudFront → WAF → ALB → EC2 → RDS

Security controls include:

- Security Groups
- Private subnets
- WAF protection
- IAM least privilege